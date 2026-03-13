using System.ComponentModel;
using CLRMd.MCP.Services;
using Microsoft.Diagnostics.Runtime;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class GCRootTools
{
    [McpServerTool, Description("Find GC roots keeping an object alive. Answers: 'Why is this object not collected?'")]
    public static string FindRoots(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Target object address in hex")] string address,
        [Description("Maximum roots to return (default: 20)")] int maxResults = 20)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;
            var targetAddr = Helpers.ParseAddress(address);
            var targetObj = heap.GetObject(targetAddr);

            if (!targetObj.IsValid)
                return Helpers.ErrorJson($"Address '{address}' does not point to a valid object on the managed heap.");

            var roots = new List<object>();
            foreach (var root in heap.EnumerateRoots())
            {
                if (roots.Count >= maxResults) break;

                if (root.Object.Address == targetAddr)
                {
                    roots.Add(new
                    {
                        rootKind = root.RootKind.ToString(),
                        rootAddress = Helpers.FormatAddress(root.Address),
                        isPinned = root.IsPinned,
                        isInterior = root.IsInterior,
                        objectAddress = Helpers.FormatAddress(root.Object.Address),
                        objectType = root.Object.Type?.Name ?? "<unknown>",
                        path = new[] { Helpers.FormatAddress(targetAddr) }
                    });
                }
            }

            // If no direct roots found, try to find through reference chain
            if (roots.Count == 0)
            {
                foreach (var root in heap.EnumerateRoots())
                {
                    if (roots.Count >= maxResults) break;

                    var seen = new HashSet<ulong>();
                    var path = FindPathBfs(heap, root.Object, targetAddr, seen, maxDepth: 5);
                    if (path != null)
                    {
                        roots.Add(new
                        {
                            rootKind = root.RootKind.ToString(),
                            rootAddress = Helpers.FormatAddress(root.Address),
                            isPinned = root.IsPinned,
                            isInterior = root.IsInterior,
                            objectAddress = Helpers.FormatAddress(root.Object.Address),
                            objectType = root.Object.Type?.Name ?? "<unknown>",
                            path = path.Select(Helpers.FormatAddress).ToArray()
                        });
                    }
                }
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "find_roots",
                data = new
                {
                    targetAddress = Helpers.FormatAddress(targetAddr),
                    targetType = targetObj.Type?.Name ?? "<unknown>",
                    roots
                },
                pagination = new { returned = roots.Count, hasMore = false }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Find reference path from one object to another, or from any root to a target.")]
    public static string RootPath(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Target object address in hex")] string address,
        [Description("Optional source object address in hex (if omitted, searches from all roots)")] string? fromAddress = null)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;
            var targetAddr = Helpers.ParseAddress(address);

            if (fromAddress != null)
            {
                var sourceAddr = Helpers.ParseAddress(fromAddress);
                var sourceObj = heap.GetObject(sourceAddr);
                if (!sourceObj.IsValid)
                    return Helpers.ErrorJson($"Source address '{fromAddress}' does not point to a valid object.");

                var seen = new HashSet<ulong>();
                var path = FindPathBfs(heap, sourceObj, targetAddr, seen, maxDepth: 10);
                if (path != null)
                {
                    return Helpers.ToJson(new
                    {
                        dumpId,
                        tool = "root_path",
                        data = new
                        {
                            found = true,
                            path = path.Select(a => new
                            {
                                address = Helpers.FormatAddress(a),
                                typeName = heap.GetObject(a).Type?.Name ?? "<unknown>"
                            }).ToList()
                        }
                    });
                }

                return Helpers.ToJson(new
                {
                    dumpId,
                    tool = "root_path",
                    data = new { found = false, message = "No path found between the two objects within max depth." }
                });
            }

            // Search from roots
            foreach (var root in heap.EnumerateRoots())
            {
                var seen = new HashSet<ulong>();
                var path = FindPathBfs(heap, root.Object, targetAddr, seen, maxDepth: 8);
                if (path != null)
                {
                    return Helpers.ToJson(new
                    {
                        dumpId,
                        tool = "root_path",
                        data = new
                        {
                            found = true,
                            rootKind = root.RootKind.ToString(),
                            path = path.Select(a => new
                            {
                                address = Helpers.FormatAddress(a),
                                typeName = heap.GetObject(a).Type?.Name ?? "<unknown>"
                            }).ToList()
                        }
                    });
                }
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "root_path",
                data = new { found = false, message = "No root path found to the target object." }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Enumerate GC roots, optionally filtered by kind (stack/handle/finalizer).")]
    public static string EnumerateRoots(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Root kind filter: Stack, StrongHandle, PinnedHandle, FinalizerQueue, etc.")] string? kind = null,
        [Description("Maximum results to return (default: 100)")] int maxResults = 100)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            ClrRootKind? filterKind = null;
            if (kind != null && Enum.TryParse<ClrRootKind>(kind, true, out var parsed))
                filterKind = parsed;

            var roots = new List<object>();
            var total = 0;

            foreach (var root in heap.EnumerateRoots())
            {
                if (filterKind.HasValue && root.RootKind != filterKind.Value) continue;
                total++;

                if (roots.Count < maxResults)
                {
                    roots.Add(new
                    {
                        rootKind = root.RootKind.ToString(),
                        rootAddress = Helpers.FormatAddress(root.Address),
                        objectAddress = Helpers.FormatAddress(root.Object.Address),
                        objectType = root.Object.Type?.Name ?? "<unknown>",
                        objectSize = (long)root.Object.Size,
                        isPinned = root.IsPinned,
                        isInterior = root.IsInterior
                    });
                }
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "enumerate_roots",
                data = new { roots },
                pagination = new { returned = roots.Count, total, hasMore = total > maxResults }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    private static List<ulong>? FindPathBfs(ClrHeap heap, ClrObject source, ulong targetAddr, HashSet<ulong> seen, int maxDepth)
    {
        if (!source.IsValid || source.IsNull) return null;
        if (source.Address == targetAddr) return [source.Address];

        var queue = new Queue<(ClrObject obj, List<ulong> path)>();
        queue.Enqueue((source, [source.Address]));
        seen.Add(source.Address);

        while (queue.Count > 0)
        {
            var (current, path) = queue.Dequeue();
            if (path.Count > maxDepth) continue;

            foreach (var refObj in current.EnumerateReferences())
            {
                if (!refObj.IsValid || refObj.IsNull) continue;
                if (!seen.Add(refObj.Address)) continue;

                var newPath = new List<ulong>(path) { refObj.Address };
                if (refObj.Address == targetAddr)
                    return newPath;

                if (newPath.Count < maxDepth)
                    queue.Enqueue((refObj, newPath));
            }
        }

        return null;
    }
}
