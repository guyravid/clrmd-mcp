using System.ComponentModel;
using CLRMd.MCP.Services;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class DumpManagementTools
{
    [McpServerTool, Description("Load a .NET memory dump file for analysis. Returns a session ID for subsequent tool calls.")]
    public static string LoadDump(
        DumpManager manager,
        [Description("Path to the .NET memory dump file")] string path)
    {
        try
        {
            var session = manager.LoadDump(path);
            var heap = session.Heap;
            var clrInfo = session.Runtime.ClrInfo;

            return Helpers.ToJson(new
            {
                dumpId = session.Id,
                tool = "load_dump",
                data = new
                {
                    sessionId = session.Id,
                    filePath = session.FilePath,
                    clrVersion = clrInfo.Version.ToString(),
                    clrFlavor = clrInfo.Flavor.ToString(),
                    architecture = clrInfo.DebuggingLibraries.FirstOrDefault()?.TargetArchitecture.ToString() ?? "Unknown",
                    canWalkHeap = heap.CanWalkHeap,
                    isServerGC = heap.IsServer,
                    subHeapCount = heap.SubHeaps.Length,
                    threadCount = session.Runtime.Threads.Length,
                    moduleCount = session.Runtime.AppDomains.SelectMany(ad => ad.Modules).Count()
                },
                warnings = !heap.CanWalkHeap
                    ? new[] { "Heap was mid-GC when dump was taken - heap walks may return partial results." }
                    : Array.Empty<string>()
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Release a loaded dump and all associated resources.")]
    public static string UnloadDump(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            manager.UnloadDump(dumpId);
            return Helpers.ToJson(new
            {
                dumpId,
                tool = "unload_dump",
                data = new { status = "unloaded", message = $"Session {dumpId} has been released." }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Show all loaded dump sessions with metadata.")]
    public static string ListDumps(DumpManager manager)
    {
        var sessions = manager.ListSessions();
        return Helpers.ToJson(new
        {
            tool = "list_dumps",
            data = new
            {
                sessions = sessions.Select(s => new
                {
                    sessionId = s.Id,
                    filePath = s.FilePath,
                    loadedAt = s.LoadedAt,
                    lastAccessed = s.LastAccessedAt,
                    estimatedMemory = Helpers.FormatSize(s.EstimatedMemoryBytes)
                }),
                count = sessions.Count
            }
        });
    }

    [McpServerTool, Description("Get detailed metadata and quick-glance diagnostics for a loaded dump.")]
    public static string DumpInfo(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var runtime = session.Runtime;
            var heap = session.Heap;
            var clrInfo = runtime.ClrInfo;

            var threadsWithExceptions = runtime.Threads.Count(t => t.CurrentException != null);
            var finalizableCount = 0;
            try { finalizableCount = heap.EnumerateFinalizableObjects().Take(10001).Count(); }
            catch { /* ignore */ }

            var pinnedCount = 0;
            try
            {
                pinnedCount = runtime.EnumerateHandles()
                    .Count(h => h.HandleKind == Microsoft.Diagnostics.Runtime.ClrHandleKind.Pinned);
            }
            catch { /* ignore */ }

            long totalHeapSize = 0;
            long lohSize = 0;
            long pohSize = 0;
            foreach (var seg in heap.Segments)
            {
                var segSize = (long)seg.ObjectRange.Length;
                totalHeapSize += segSize;
                if (seg.Kind == Microsoft.Diagnostics.Runtime.GCSegmentKind.Large)
                    lohSize += segSize;
                if (seg.Kind == Microsoft.Diagnostics.Runtime.GCSegmentKind.Pinned)
                    pohSize += segSize;
            }

            var warnings = new List<string>();
            if (!heap.CanWalkHeap)
                warnings.Add("Heap was mid-GC - results may be partial.");
            if (lohSize > totalHeapSize * 0.5 && totalHeapSize > 0)
                warnings.Add($"LOH is {lohSize * 100.0 / totalHeapSize:F0}% of total heap - possible large object pressure.");
            if (pohSize > totalHeapSize * 0.3 && totalHeapSize > 0)
                warnings.Add($"POH is {pohSize * 100.0 / totalHeapSize:F0}% of total heap - many pinned objects.");

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "dump_info",
                data = new
                {
                    filePath = session.FilePath,
                    clrVersion = clrInfo.Version.ToString(),
                    clrFlavor = clrInfo.Flavor.ToString(),
                    canWalkHeap = heap.CanWalkHeap,
                    isServerGC = heap.IsServer,
                    subHeapCount = heap.SubHeaps.Length,
                    threadCount = runtime.Threads.Length,
                    threadsWithExceptions,
                    moduleCount = runtime.AppDomains.SelectMany(ad => ad.Modules).Count(),
                    appDomainCount = runtime.AppDomains.Length,
                    totalHeapSize = Helpers.FormatSize(totalHeapSize),
                    lohSize = Helpers.FormatSize(lohSize),
                    pohSize = Helpers.FormatSize(pohSize),
                    finalizableObjectCount = finalizableCount > 10000 ? "10000+" : finalizableCount.ToString(),
                    pinnedObjectCount = pinnedCount,
                    loadedAt = session.LoadedAt,
                    lastAccessed = session.LastAccessedAt
                },
                warnings
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Flush cached ClrMD data to reclaim memory. All previously obtained objects become invalid.")]
    public static string FlushCache(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            manager.FlushCache(dumpId);
            return Helpers.ToJson(new
            {
                dumpId,
                tool = "flush_cache",
                data = new { status = "flushed", message = "Cache cleared. All previously obtained ClrMD objects are now invalid." }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }
}
