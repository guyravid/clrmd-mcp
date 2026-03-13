using System.ComponentModel;
using CLRMd.MCP.Services;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class HeapIntegrityTools
{
    [McpServerTool, Description("Check a single object for heap corruption.")]
    public static string VerifyObject(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Object address in hex")] string address)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;
            var addr = Helpers.ParseAddress(address);
            var obj = heap.GetObject(addr);

            if (!obj.IsValid)
                return Helpers.ErrorJson($"Address '{address}' does not point to a valid object on the managed heap.");

            var isCorrupted = heap.IsObjectCorrupted(addr, out var corruption);

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "verify_object",
                data = new
                {
                    address = Helpers.FormatAddress(addr),
                    typeName = obj.Type?.Name ?? "<unknown>",
                    isCorrupted,
                    corruptionKind = corruption?.Kind.ToString(),
                    status = isCorrupted ? "corrupted" : "valid"
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Scan the entire heap for corruption. Returns list of corrupted objects with corruption kind.")]
    public static string VerifyHeap(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Maximum errors to report (default: 100)")] int maxErrors = 100)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            var errors = new List<object>();
            var total = 0;

            foreach (var corruption in heap.VerifyHeap())
            {
                total++;
                if (errors.Count < maxErrors)
                {
                    errors.Add(new
                    {
                        objectAddress = Helpers.FormatAddress(corruption.Object.Address),
                        typeName = corruption.Object.Type?.Name ?? "<unknown>",
                        corruptionKind = corruption.Kind.ToString(),
                        offset = corruption.Offset
                    });
                }
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "verify_heap",
                data = new
                {
                    isHealthy = total == 0,
                    errors
                },
                pagination = new { returned = errors.Count, total, hasMore = total > maxErrors }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }
}
