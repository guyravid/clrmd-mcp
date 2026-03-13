using System.ComponentModel;
using CLRMd.MCP.Services;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class FinalizerTools
{
    [McpServerTool, Description("List objects pending finalization with type and size.")]
    public static string FinalizerQueue(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Maximum results to return (default: 50)")] int maxResults = 50)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            var objects = new List<object>();
            var total = 0;

            foreach (var obj in heap.EnumerateFinalizableObjects())
            {
                if (!obj.IsValid) continue;
                total++;

                if (objects.Count < maxResults)
                {
                    objects.Add(new
                    {
                        address = Helpers.FormatAddress(obj.Address),
                        typeName = obj.Type?.Name ?? "<unknown>",
                        size = (long)obj.Size,
                        sizeFormatted = Helpers.FormatSize(obj.Size)
                    });
                }
            }

            // Group by type for summary
            var typeSummary = objects
                .GroupBy(o => ((dynamic)o).typeName as string)
                .Select(g => new { typeName = g.Key, count = g.Count() })
                .OrderByDescending(t => t.count)
                .Take(20)
                .ToList();

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "finalizer_queue",
                data = new
                {
                    objects,
                    typeSummary,
                    totalFinalizableObjects = total
                },
                pagination = new { returned = objects.Count, total, hasMore = total > maxResults }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }
}
