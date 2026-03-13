using System.ComponentModel;
using CLRMd.MCP.Services;
using Microsoft.Diagnostics.Runtime;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class ObjectAnalysisTools
{
    [McpServerTool, Description("Find objects by type name (substring match, case-insensitive). Returns addresses for drill-down.")]
    public static string FindObjects(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Type name substring to search for")] string typeName,
        [Description("Maximum results to return (default: 50)")] int maxResults = 50)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;
            var total = 0;

            var results = new List<object>();
            foreach (var obj in heap.EnumerateObjects())
            {
                if (!obj.IsValid || obj.IsFree) continue;
                var name = obj.Type?.Name;
                if (name == null) continue;
                if (!name.Contains(typeName, StringComparison.OrdinalIgnoreCase)) continue;

                total++;
                if (results.Count < maxResults)
                {
                    results.Add(new
                    {
                        address = Helpers.FormatAddress(obj.Address),
                        typeName = name,
                        size = (long)obj.Size,
                        sizeFormatted = Helpers.FormatSize(obj.Size)
                    });
                }
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "find_objects",
                data = new { objects = results },
                pagination = new { returned = results.Count, total, hasMore = total > maxResults }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Inspect a single object's type, size, generation, all fields with values, and sync block info.")]
    public static string InspectObject(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Object address in hex (e.g., 0x1A2B3C)")] string address)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;
            var addr = Helpers.ParseAddress(address);
            var obj = heap.GetObject(addr);

            if (!obj.IsValid)
                return Helpers.ErrorJson($"Address '{address}' does not point to a valid object on the managed heap.");

            var type = obj.Type;
            var seg = heap.GetSegmentByAddress(addr);
            var generation = seg != null ? seg.GetGeneration(addr).ToString() : "Unknown";

            var fields = new List<object>();
            if (type != null)
            {
                foreach (var field in type.Fields)
                {
                    fields.Add(ReadFieldValue(obj, field));
                }
            }

            object? syncBlockInfo = null;
            var syncBlock = obj.SyncBlock;
            if (syncBlock != null)
            {
                syncBlockInfo = new
                {
                    index = syncBlock.Index,
                    isMonitorHeld = syncBlock.IsMonitorHeld,
                    recursionCount = syncBlock.RecursionCount,
                    waitingThreadCount = syncBlock.WaitingThreadCount,
                    isCCW = syncBlock.IsComCallWrapper,
                    isRCW = syncBlock.IsRuntimeCallWrapper
                };
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "inspect_object",
                data = new
                {
                    address = Helpers.FormatAddress(addr),
                    typeName = type?.Name ?? "<unknown>",
                    size = (long)obj.Size,
                    sizeFormatted = Helpers.FormatSize(obj.Size),
                    generation,
                    isArray = obj.IsArray,
                    isString = type?.IsString == true,
                    isException = obj.IsException,
                    containsPointers = obj.ContainsPointers,
                    fields,
                    syncBlock = syncBlockInfo,
                    stringValue = type?.IsString == true ? obj.AsString() : null
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Walk object reference graph to see what objects are referenced by a given object.")]
    public static string ObjectReferences(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Object address in hex")] string address,
        [Description("Maximum depth to walk (default: 1)")] int maxDepth = 1,
        [Description("Maximum results to return (default: 50)")] int maxResults = 50)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;
            var addr = Helpers.ParseAddress(address);
            var obj = heap.GetObject(addr);

            if (!obj.IsValid)
                return Helpers.ErrorJson($"Address '{address}' does not point to a valid object on the managed heap.");

            var refs = new List<object>();
            WalkReferences(heap, obj, 0, maxDepth, maxResults, refs);

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "object_references",
                data = new
                {
                    sourceAddress = Helpers.FormatAddress(addr),
                    sourceType = obj.Type?.Name ?? "<unknown>",
                    references = refs
                },
                pagination = new { returned = refs.Count, hasMore = refs.Count >= maxResults }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Read a specific field value from an object. Supports dot-notation path like '_items._array'.")]
    public static string ReadField(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Object address in hex")] string address,
        [Description("Field path (supports dot-notation like '_items._array')")] string fieldPath)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;
            var addr = Helpers.ParseAddress(address);
            var obj = heap.GetObject(addr);

            if (!obj.IsValid)
                return Helpers.ErrorJson($"Address '{address}' does not point to a valid object on the managed heap.");

            var parts = fieldPath.Split('.');
            ClrObject current = obj;

            for (int i = 0; i < parts.Length; i++)
            {
                var fieldName = parts[i];
                var type = current.Type;
                if (type == null)
                    return Helpers.ErrorJson($"Object at step '{string.Join(".", parts.Take(i))}' has no type info.");

                var field = type.GetFieldByName(fieldName);
                if (field == null)
                    return Helpers.ErrorJson($"Field '{fieldName}' not found on type '{type.Name}'.");

                if (i < parts.Length - 1)
                {
                    if (field.IsObjectReference)
                        current = current.ReadObjectField(fieldName);
                    else
                        return Helpers.ErrorJson($"Field '{fieldName}' is not a reference type - cannot navigate further.");
                }
                else
                {
                    var value = ReadFieldValue(current, field);
                    return Helpers.ToJson(new
                    {
                        dumpId,
                        tool = "read_field",
                        data = value
                    });
                }
            }

            return Helpers.ErrorJson("Empty field path.");
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Inspect array elements with pagination. Shows length, rank, element type, and element values.")]
    public static string InspectArray(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Array object address in hex")] string address,
        [Description("Start index (default: 0)")] int start = 0,
        [Description("Number of elements to return (default: 50)")] int count = 50)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;
            var addr = Helpers.ParseAddress(address);
            var obj = heap.GetObject(addr);

            if (!obj.IsValid)
                return Helpers.ErrorJson($"Address '{address}' does not point to a valid object on the managed heap.");
            if (!obj.IsArray)
                return Helpers.ErrorJson($"Object at '{address}' is not an array (type: {obj.Type?.Name}).");

            var array = obj.AsArray();
            var elementType = obj.Type?.ComponentType;
            var elements = new List<object>();

            var end = Math.Min(start + count, array.Length);
            for (int i = start; i < end; i++)
            {
                try
                {
                    if (elementType?.IsObjectReference == true)
                    {
                        var elem = array.GetObjectValue(i);
                        elements.Add(new
                        {
                            index = i,
                            address = elem.IsNull ? null : Helpers.FormatAddress(elem.Address),
                            typeName = elem.Type?.Name ?? (elem.IsNull ? "null" : "<unknown>"),
                            isNull = elem.IsNull
                        });
                    }
                    else if (elementType?.IsString == true)
                    {
                        var elem = array.GetObjectValue(i);
                        elements.Add(new
                        {
                            index = i,
                            value = elem.IsNull ? null : elem.AsString(),
                            isNull = elem.IsNull
                        });
                    }
                    else
                    {
                        elements.Add(new { index = i, value = "<value type - use inspect_object for details>" });
                    }
                }
                catch
                {
                    elements.Add(new { index = i, value = "<error reading element>" });
                }
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "inspect_array",
                data = new
                {
                    address = Helpers.FormatAddress(addr),
                    typeName = obj.Type?.Name ?? "<unknown>",
                    length = array.Length,
                    rank = array.Rank,
                    elementType = elementType?.Name ?? "<unknown>",
                    elements
                },
                pagination = new { returned = elements.Count, total = array.Length, hasMore = end < array.Length }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    private static object ReadFieldValue(ClrObject obj, ClrInstanceField field)
    {
        try
        {
            var fieldName = field.Name ?? "<unnamed>";
            var fieldType = field.Type?.Name ?? "<unknown>";

            if (field.IsObjectReference)
            {
                var refObj = obj.ReadObjectField(fieldName);
                if (refObj.IsNull)
                    return new { name = fieldName, type = fieldType, value = (string?)"null", offset = field.Offset };

                if (field.Type?.IsString == true)
                {
                    var str = refObj.AsString();
                    var preview = str != null && str.Length > 200 ? str[..200] + "..." : str;
                    return new { name = fieldName, type = fieldType, value = preview, offset = field.Offset };
                }

                return new
                {
                    name = fieldName,
                    type = fieldType,
                    value = Helpers.FormatAddress(refObj.Address),
                    offset = field.Offset,
                    refTypeName = refObj.Type?.Name ?? "<unknown>"
                };
            }

            if (field.IsPrimitive)
            {
                var value = field.ElementType switch
                {
                    ClrElementType.Boolean => obj.ReadField<bool>(fieldName).ToString(),
                    ClrElementType.Char => obj.ReadField<char>(fieldName).ToString(),
                    ClrElementType.Int8 => obj.ReadField<sbyte>(fieldName).ToString(),
                    ClrElementType.UInt8 => obj.ReadField<byte>(fieldName).ToString(),
                    ClrElementType.Int16 => obj.ReadField<short>(fieldName).ToString(),
                    ClrElementType.UInt16 => obj.ReadField<ushort>(fieldName).ToString(),
                    ClrElementType.Int32 => obj.ReadField<int>(fieldName).ToString(),
                    ClrElementType.UInt32 => obj.ReadField<uint>(fieldName).ToString(),
                    ClrElementType.Int64 => obj.ReadField<long>(fieldName).ToString(),
                    ClrElementType.UInt64 => obj.ReadField<ulong>(fieldName).ToString(),
                    ClrElementType.Float => obj.ReadField<float>(fieldName).ToString(),
                    ClrElementType.Double => obj.ReadField<double>(fieldName).ToString(),
                    ClrElementType.NativeInt => obj.ReadField<nint>(fieldName).ToString(),
                    ClrElementType.NativeUInt => obj.ReadField<nuint>(fieldName).ToString(),
                    _ => "<unsupported primitive>"
                };
                return new { name = fieldName, type = fieldType, value, offset = field.Offset };
            }

            if (field.IsValueType)
            {
                return new { name = fieldName, type = fieldType, value = "<embedded struct>", offset = field.Offset };
            }

            return new { name = fieldName, type = fieldType, value = "<unknown>", offset = field.Offset };
        }
        catch
        {
            return new { name = field.Name ?? "<unnamed>", type = field.Type?.Name ?? "<unknown>", value = "<error reading>", offset = field.Offset };
        }
    }

    private static void WalkReferences(ClrHeap heap, ClrObject obj, int depth, int maxDepth, int maxResults, List<object> results)
    {
        if (depth > maxDepth || results.Count >= maxResults) return;

        foreach (var refWithField in obj.EnumerateReferencesWithFields())
        {
            if (results.Count >= maxResults) break;
            var refObj = refWithField.Object;
            if (!refObj.IsValid || refObj.IsNull) continue;

            var entry = new
            {
                address = Helpers.FormatAddress(refObj.Address),
                typeName = refObj.Type?.Name ?? "<unknown>",
                size = (long)refObj.Size,
                fieldName = refWithField.Field?.Name,
                depth = depth + 1,
                isArrayElement = refWithField.IsArrayElement
            };
            results.Add(entry);

            if (depth + 1 < maxDepth)
                WalkReferences(heap, refObj, depth + 1, maxDepth, maxResults, results);
        }
    }
}
