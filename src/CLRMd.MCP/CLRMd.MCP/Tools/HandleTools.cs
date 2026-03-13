using System.ComponentModel;
using CLRMd.MCP.Services;
using Microsoft.Diagnostics.Runtime;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class HandleTools
{
    [McpServerTool, Description("List GC handles with kind, target type, and address.")]
    public static string ListHandles(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Handle kind filter: Strong, Pinned, WeakShort, WeakLong, RefCounted, Dependent, etc.")] string? kind = null,
        [Description("Maximum results to return (default: 100)")] int maxResults = 100)
    {
        try
        {
            var session = manager.GetSession(dumpId);

            ClrHandleKind? filterKind = null;
            if (kind != null && Enum.TryParse<ClrHandleKind>(kind, true, out var parsed))
                filterKind = parsed;

            var handles = new List<object>();
            var total = 0;

            foreach (var handle in session.Runtime.EnumerateHandles())
            {
                if (filterKind.HasValue && handle.HandleKind != filterKind.Value) continue;
                total++;

                if (handles.Count < maxResults)
                {
                    handles.Add(new
                    {
                        handleKind = handle.HandleKind.ToString(),
                        address = Helpers.FormatAddress(handle.Address),
                        objectAddress = Helpers.FormatAddress(handle.Object.Address),
                        objectType = handle.Object.Type?.Name ?? "<unknown>",
                        isPinned = handle.IsPinned,
                        isStrong = handle.IsStrong,
                        referenceCount = handle.ReferenceCount,
                        appDomain = handle.AppDomain?.Name
                    });
                }
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "list_handles",
                data = new { handles },
                pagination = new { returned = handles.Count, total, hasMore = total > maxResults }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Get GC handle distribution summary by kind with counts.")]
    public static string HandleStats(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);

            var handleCounts = new Dictionary<string, int>();
            var pinnedCount = 0;
            var totalCount = 0;

            foreach (var handle in session.Runtime.EnumerateHandles())
            {
                totalCount++;
                var kindName = handle.HandleKind.ToString();
                handleCounts[kindName] = handleCounts.GetValueOrDefault(kindName) + 1;

                if (handle.IsPinned)
                    pinnedCount++;
            }

            var distribution = handleCounts
                .OrderByDescending(kv => kv.Value)
                .Select(kv => new { kind = kv.Key, count = kv.Value })
                .ToList();

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "handle_stats",
                data = new
                {
                    distribution,
                    totalHandles = totalCount,
                    pinnedObjectCount = pinnedCount
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }
}
