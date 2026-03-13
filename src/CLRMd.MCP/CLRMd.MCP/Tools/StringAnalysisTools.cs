using System.ComponentModel;
using CLRMd.MCP.Services;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class StringAnalysisTools
{
    [McpServerTool, Description("Find duplicate strings and the total wasted bytes from string duplication.")]
    public static string DuplicateStrings(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Minimum duplicate count to report (default: 5)")] int minCount = 5,
        [Description("Maximum results to return (default: 50)")] int maxResults = 50)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            var stringCounts = new Dictionary<string, (int count, long singleSize)>();

            foreach (var obj in heap.EnumerateObjects())
            {
                if (!obj.IsValid || obj.IsFree || obj.Type?.IsString != true) continue;

                var str = obj.AsString();
                if (str == null) continue;

                if (stringCounts.TryGetValue(str, out var entry))
                    stringCounts[str] = (entry.count + 1, entry.singleSize);
                else
                    stringCounts[str] = (1, (long)obj.Size);
            }

            var duplicates = stringCounts
                .Where(kv => kv.Value.count >= minCount)
                .OrderByDescending(kv => (long)(kv.Value.count - 1) * kv.Value.singleSize)
                .Take(maxResults)
                .Select(kv =>
                {
                    var preview = kv.Key.Length > 100 ? kv.Key[..100] + "..." : kv.Key;
                    return new
                    {
                        value = preview,
                        length = kv.Key.Length,
                        count = kv.Value.count,
                        wastedBytes = (long)(kv.Value.count - 1) * kv.Value.singleSize,
                        wastedFormatted = Helpers.FormatSize((long)(kv.Value.count - 1) * kv.Value.singleSize)
                    };
                })
                .ToList();

            var totalWasted = duplicates.Sum(d => d.wastedBytes);

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "duplicate_strings",
                data = new
                {
                    duplicates,
                    totalWastedBytes = totalWasted,
                    totalWastedFormatted = Helpers.FormatSize(totalWasted)
                },
                pagination = new { returned = duplicates.Count, hasMore = stringCounts.Count(kv => kv.Value.count >= minCount) > maxResults }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Find large strings with their length and a truncated preview.")]
    public static string LargeStrings(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Minimum string length to report (default: 1000)")] int minLength = 1000,
        [Description("Maximum results to return (default: 50)")] int maxResults = 50)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            var results = new List<object>();
            var total = 0;

            foreach (var obj in heap.EnumerateObjects())
            {
                if (!obj.IsValid || obj.IsFree || obj.Type?.IsString != true) continue;

                var str = obj.AsString();
                if (str == null || str.Length < minLength) continue;

                total++;
                if (results.Count < maxResults)
                {
                    var preview = str.Length > 200 ? str[..200] + "..." : str;
                    results.Add(new
                    {
                        address = Helpers.FormatAddress(obj.Address),
                        length = str.Length,
                        size = (long)obj.Size,
                        sizeFormatted = Helpers.FormatSize(obj.Size),
                        preview
                    });
                }
            }

            results.Sort((a, b) => -((dynamic)a).length.CompareTo(((dynamic)b).length));

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "large_strings",
                data = new { strings = results },
                pagination = new { returned = results.Count, total, hasMore = total > maxResults }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }
}
