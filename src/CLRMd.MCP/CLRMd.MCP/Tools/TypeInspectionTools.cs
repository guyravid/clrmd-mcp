using System.ComponentModel;
using CLRMd.MCP.Services;
using Microsoft.Diagnostics.Runtime;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class TypeInspectionTools
{
    [McpServerTool, Description("Get full type metadata: name, base type, interfaces, size, flags, method table.")]
    public static string TypeDetails(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Exact or partial type name")] string typeName)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var type = FindType(session, typeName);
            if (type == null)
                return Helpers.ErrorJson($"No type matching '{typeName}' found. Use find_type with a broader pattern.");

            var interfaces = type.EnumerateInterfaces().Select(i => i.Name).ToList();

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "type_details",
                data = new
                {
                    name = type.Name,
                    methodTable = Helpers.FormatAddress(type.MethodTable),
                    baseType = type.BaseType?.Name,
                    metadataToken = type.MetadataToken,
                    staticSize = type.StaticSize,
                    componentSize = type.ComponentSize,
                    containsPointers = type.ContainsPointers,
                    isArray = type.IsArray,
                    isEnum = type.IsEnum,
                    isException = type.IsException,
                    isFinalizable = type.IsFinalizable,
                    isValueType = type.IsValueType,
                    isString = type.IsString,
                    moduleName = type.Module?.Name,
                    interfaces,
                    fieldCount = type.Fields.Length,
                    staticFieldCount = type.StaticFields.Length,
                    methodCount = type.Methods.Length
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Get instance and static field layout for a type with types, offsets, and sizes.")]
    public static string TypeFields(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Type name")] string typeName)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var type = FindType(session, typeName);
            if (type == null)
                return Helpers.ErrorJson($"No type matching '{typeName}' found.");

            var instanceFields = type.Fields.Select(f => new
            {
                name = f.Name,
                type = f.Type?.Name ?? "<unknown>",
                elementType = f.ElementType.ToString(),
                offset = f.Offset,
                size = f.Size,
                isPrimitive = f.IsPrimitive,
                isValueType = f.IsValueType,
                isObjectReference = f.IsObjectReference
            }).ToList();

            var staticFields = type.StaticFields.Select(f => new
            {
                name = f.Name,
                type = f.Type?.Name ?? "<unknown>",
                elementType = f.ElementType.ToString(),
                offset = f.Offset,
                size = f.Size
            }).ToList();

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "type_fields",
                data = new
                {
                    typeName = type.Name,
                    instanceFields,
                    staticFields,
                    totalInstanceSize = type.StaticSize
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Get methods of a type with signatures and compilation type (JIT/NGEN/R2R).")]
    public static string TypeMethods(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Type name")] string typeName,
        [Description("Method name filter (substring, case-insensitive)")] string? nameFilter = null)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var type = FindType(session, typeName);
            if (type == null)
                return Helpers.ErrorJson($"No type matching '{typeName}' found.");

            var methods = type.Methods
                .Where(m => nameFilter == null || (m.Name?.Contains(nameFilter, StringComparison.OrdinalIgnoreCase) ?? false))
                .Select(m => new
                {
                    name = m.Name,
                    signature = m.Signature,
                    methodDesc = Helpers.FormatAddress(m.MethodDesc),
                    nativeCode = Helpers.FormatAddress(m.NativeCode),
                    compilationType = m.CompilationType.ToString(),
                    metadataToken = m.MetadataToken
                })
                .ToList();

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "type_methods",
                data = new
                {
                    typeName = type.Name,
                    methods,
                    totalMethods = methods.Count
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Read static field values for a type (per AppDomain).")]
    public static string TypeStatics(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Type name")] string typeName)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var type = FindType(session, typeName);
            if (type == null)
                return Helpers.ErrorJson($"No type matching '{typeName}' found.");

            var statics = new List<object>();
            foreach (var field in type.StaticFields)
            {
                foreach (var appDomain in session.Runtime.AppDomains)
                {
                    try
                    {
                        if (!field.IsInitialized(appDomain)) continue;

                        string? value;
                        if (field.IsObjectReference)
                        {
                            var obj = field.ReadObject(appDomain);
                            if (obj.IsNull)
                                value = "null";
                            else if (field.Type?.IsString == true)
                                value = obj.AsString();
                            else
                                value = Helpers.FormatAddress(obj.Address);
                        }
                        else if (field.IsPrimitive)
                        {
                            value = field.ElementType switch
                            {
                                ClrElementType.Boolean => field.Read<bool>(appDomain).ToString(),
                                ClrElementType.Int32 => field.Read<int>(appDomain).ToString(),
                                ClrElementType.Int64 => field.Read<long>(appDomain).ToString(),
                                ClrElementType.Double => field.Read<double>(appDomain).ToString(),
                                ClrElementType.Float => field.Read<float>(appDomain).ToString(),
                                _ => "<primitive>"
                            };
                        }
                        else
                        {
                            value = "<value type>";
                        }

                        statics.Add(new
                        {
                            name = field.Name,
                            type = field.Type?.Name ?? "<unknown>",
                            appDomain = appDomain.Name,
                            value
                        });
                    }
                    catch
                    {
                        statics.Add(new
                        {
                            name = field.Name,
                            type = field.Type?.Name ?? "<unknown>",
                            appDomain = appDomain.Name,
                            value = "<error reading>"
                        });
                    }
                }
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "type_statics",
                data = new { typeName = type.Name, statics }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Search for types by name pattern (substring, case-insensitive). Returns matching type names with method tables.")]
    public static string FindType(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Type name pattern (substring, case-insensitive)")] string namePattern,
        [Description("Maximum results to return (default: 50)")] int maxResults = 50)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            var seen = new HashSet<ulong>();
            var types = new List<object>();
            var total = 0;

            foreach (var obj in heap.EnumerateObjects())
            {
                if (!obj.IsValid || obj.IsFree || obj.Type == null) continue;
                if (!seen.Add(obj.Type.MethodTable)) continue;

                var name = obj.Type.Name;
                if (name == null || !name.Contains(namePattern, StringComparison.OrdinalIgnoreCase)) continue;

                total++;
                if (types.Count < maxResults)
                {
                    types.Add(new
                    {
                        typeName = name,
                        methodTable = Helpers.FormatAddress(obj.Type.MethodTable),
                        baseType = obj.Type.BaseType?.Name,
                        isValueType = obj.Type.IsValueType,
                        isFinalizable = obj.Type.IsFinalizable,
                        moduleName = obj.Type.Module?.Name
                    });
                }
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "find_type",
                data = new { types },
                pagination = new { returned = types.Count, total, hasMore = total > maxResults }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    internal static ClrType? FindType(DumpSession session, string typeName)
    {
        // Try exact match first
        var type = session.Heap.GetTypeByName(typeName);
        if (type != null) return type;

        // Try substring match across heap objects
        foreach (var obj in session.Heap.EnumerateObjects())
        {
            if (!obj.IsValid || obj.IsFree || obj.Type == null) continue;
            if (obj.Type.Name?.Contains(typeName, StringComparison.OrdinalIgnoreCase) == true)
                return obj.Type;
        }

        return null;
    }
}
