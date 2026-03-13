using System.ComponentModel;
using CLRMd.MCP.Services;
using Microsoft.Diagnostics.Runtime;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class MemoryTools
{
    [McpServerTool, Description("Get out-of-memory diagnostics if the dump was captured during an OOM event.")]
    public static string OomInfo(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            foreach (var subHeap in heap.SubHeaps)
            {
                // Access OOM info through sub-heap if available
                // The API doesn't expose OOM info directly on ClrHeap in v3
                // We check through runtime internals
            }

            // Try to find OOM info through threads with OOM exceptions
            var oomThreads = session.Runtime.Threads
                .Where(t => t.CurrentException?.Type?.Name?.Contains("OutOfMemory") == true)
                .Select(t => new
                {
                    threadId = t.ManagedThreadId,
                    exceptionMessage = t.CurrentException!.Message,
                    exceptionType = t.CurrentException.Type?.Name
                })
                .ToList();

            if (oomThreads.Count == 0)
            {
                return Helpers.ToJson(new
                {
                    dumpId,
                    tool = "oom_info",
                    data = new
                    {
                        hasOomInfo = false,
                        message = "No OOM diagnostics available. The dump may not have been captured during an OOM event."
                    }
                });
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "oom_info",
                data = new
                {
                    hasOomInfo = true,
                    oomThreads,
                    heapSize = Helpers.FormatSize(heap.Segments.Sum(s => (long)s.ObjectRange.Length)),
                    segmentCount = heap.Segments.Length,
                    gcMemory = Helpers.FormatSize(GC.GetTotalMemory(false))
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Get COM interop diagnostics: CCWs (COM Callable Wrappers) and RCWs (Runtime Callable Wrappers).")]
    public static string ComInterop(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Maximum results to return (default: 50)")] int maxResults = 50)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            var ccws = new List<object>();
            var rcws = new List<object>();

            foreach (var obj in heap.EnumerateObjects())
            {
                if (!obj.IsValid || obj.IsFree) continue;

                if (obj.HasComCallableWrapper && ccws.Count < maxResults)
                {
                    var ccw = obj.GetComCallableWrapper();
                    if (ccw != null)
                    {
                        ccws.Add(new
                        {
                            objectAddress = Helpers.FormatAddress(obj.Address),
                            typeName = obj.Type?.Name ?? "<unknown>",
                            refCount = ccw.RefCount,
                            interfaceCount = ccw.Interfaces.Length
                        });
                    }
                }

                if (obj.HasRuntimeCallableWrapper && rcws.Count < maxResults)
                {
                    var rcw = obj.GetRuntimeCallableWrapper();
                    if (rcw != null)
                    {
                        rcws.Add(new
                        {
                            objectAddress = Helpers.FormatAddress(obj.Address),
                            typeName = obj.Type?.Name ?? "<unknown>",
                            refCount = rcw.RefCount,
                            isDisconnected = rcw.IsDisconnected,
                            interfaceCount = rcw.Interfaces.Length
                        });
                    }
                }

                if (ccws.Count >= maxResults && rcws.Count >= maxResults)
                    break;
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "com_interop",
                data = new
                {
                    ccws = new { items = ccws, count = ccws.Count },
                    rcws = new { items = rcws, count = rcws.Count }
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Get memory region information for CLR native heaps.")]
    public static string MemoryRegions(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);

            var regions = new List<object>();
            foreach (var nativeHeap in session.Runtime.EnumerateClrNativeHeaps())
            {
                regions.Add(new
                {
                    kind = nativeHeap.Kind.ToString(),
                    start = Helpers.FormatAddress(nativeHeap.MemoryRange.Start),
                    end = Helpers.FormatAddress(nativeHeap.MemoryRange.End),
                    size = Helpers.FormatSize(nativeHeap.MemoryRange.Length),
                    sizeBytes = (long)nativeHeap.MemoryRange.Length,
                    state = nativeHeap.State.ToString()
                });
            }

            var totalSize = regions.Sum(r => ((dynamic)r).sizeBytes);

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "memory_regions",
                data = new
                {
                    regions,
                    totalRegions = regions.Count,
                    totalSize = Helpers.FormatSize(totalSize)
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }
}
