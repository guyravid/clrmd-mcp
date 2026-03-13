using System.ComponentModel;
using CLRMd.MCP.Services;
using Microsoft.Diagnostics.Runtime;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class HeapOverviewTools
{
    [McpServerTool, Description("Get heap memory statistics and GC generation breakdown for a loaded dump.")]
    public static string HeapStats(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            long totalObjects = 0;
            long totalSize = 0;
            long freeObjects = 0;
            long freeSize = 0;
            var genCounts = new long[7]; // Gen0-2, Large, Pinned, Frozen, Unknown
            var genSizes = new long[7];

            foreach (var obj in heap.EnumerateObjects())
            {
                if (!obj.IsValid) continue;

                var size = (long)obj.Size;
                if (obj.IsFree)
                {
                    freeObjects++;
                    freeSize += size;
                    continue;
                }

                totalObjects++;
                totalSize += size;

                var seg = heap.GetSegmentByAddress(obj.Address);
                if (seg != null)
                {
                    var gen = (int)seg.GetGeneration(obj.Address);
                    if (gen >= 0 && gen < genCounts.Length)
                    {
                        genCounts[gen]++;
                        genSizes[gen] += size;
                    }
                }
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "heap_stats",
                data = new
                {
                    totalObjects,
                    totalSize = Helpers.FormatSize(totalSize),
                    totalSizeBytes = totalSize,
                    freeObjects,
                    freeSize = Helpers.FormatSize(freeSize),
                    generations = new[]
                    {
                        new { name = "Gen0", objectCount = genCounts[0], size = Helpers.FormatSize(genSizes[0]), sizeBytes = genSizes[0] },
                        new { name = "Gen1", objectCount = genCounts[1], size = Helpers.FormatSize(genSizes[1]), sizeBytes = genSizes[1] },
                        new { name = "Gen2", objectCount = genCounts[2], size = Helpers.FormatSize(genSizes[2]), sizeBytes = genSizes[2] },
                        new { name = "LOH", objectCount = genCounts[3], size = Helpers.FormatSize(genSizes[3]), sizeBytes = genSizes[3] },
                        new { name = "POH", objectCount = genCounts[4], size = Helpers.FormatSize(genSizes[4]), sizeBytes = genSizes[4] },
                        new { name = "Frozen", objectCount = genCounts[5], size = Helpers.FormatSize(genSizes[5]), sizeBytes = genSizes[5] },
                    },
                    subHeapCount = heap.SubHeaps.Length,
                    isServerGC = heap.IsServer,
                    segmentCount = heap.Segments.Length
                },
                warnings = !heap.CanWalkHeap
                    ? new[] { "Heap was mid-GC - results may be partial." }
                    : Array.Empty<string>()
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Get type histogram showing most impactful types by total size and count.")]
    public static string TypeHistogram(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Number of top types to return (default: 30)")] int top = 30,
        [Description("Minimum instance count filter")] int minCount = 0,
        [Description("Minimum total size filter in bytes")] long minSize = 0,
        [Description("Type name substring filter (case-insensitive)")] string? nameFilter = null)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            var typeBuckets = new Dictionary<string, (long count, long totalSize)>();

            foreach (var obj in heap.EnumerateObjects())
            {
                if (!obj.IsValid || obj.IsFree) continue;
                var typeName = obj.Type?.Name ?? "<unknown>";

                if (nameFilter != null && !typeName.Contains(nameFilter, StringComparison.OrdinalIgnoreCase))
                    continue;

                if (typeBuckets.TryGetValue(typeName, out var bucket))
                    typeBuckets[typeName] = (bucket.count + 1, bucket.totalSize + (long)obj.Size);
                else
                    typeBuckets[typeName] = (1, (long)obj.Size);
            }

            var results = typeBuckets
                .Where(t => t.Value.count >= minCount && t.Value.totalSize >= minSize)
                .OrderByDescending(t => t.Value.totalSize)
                .Take(top)
                .Select((t, i) => new
                {
                    rank = i + 1,
                    typeName = t.Key,
                    count = t.Value.count,
                    totalSize = Helpers.FormatSize(t.Value.totalSize),
                    totalSizeBytes = t.Value.totalSize
                })
                .ToList();

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "type_histogram",
                data = new { types = results },
                pagination = new
                {
                    returned = results.Count,
                    total = typeBuckets.Count,
                    hasMore = typeBuckets.Count > top
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Get per-generation object count, size, and segment count.")]
    public static string GenerationBreakdown(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            var genSegCounts = new int[7];
            foreach (var seg in heap.Segments)
            {
                var idx = (int)seg.Kind;
                if (idx >= 0 && idx < genSegCounts.Length)
                    genSegCounts[idx]++;
            }

            var genCounts = new long[7];
            var genSizes = new long[7];

            foreach (var obj in heap.EnumerateObjects())
            {
                if (!obj.IsValid || obj.IsFree) continue;
                var seg = heap.GetSegmentByAddress(obj.Address);
                if (seg != null)
                {
                    var gen = (int)seg.GetGeneration(obj.Address);
                    if (gen >= 0 && gen < genCounts.Length)
                    {
                        genCounts[gen]++;
                        genSizes[gen] += (long)obj.Size;
                    }
                }
            }

            var names = new[] { "Gen0", "Gen1", "Gen2", "LOH", "POH", "Frozen", "Ephemeral" };
            var generations = names.Select((name, i) => new
            {
                name,
                objectCount = genCounts[i],
                size = Helpers.FormatSize(genSizes[i]),
                sizeBytes = genSizes[i],
                segmentCount = genSegCounts[i]
            }).ToList();

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "generation_breakdown",
                data = new { generations }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Get memory segment layout showing all GC segments with kind, address range, and sizes.")]
    public static string SegmentMap(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var heap = session.Heap;

            var segments = heap.Segments.Select(seg => new
            {
                kind = seg.Kind.ToString(),
                startAddress = Helpers.FormatAddress(seg.ObjectRange.Start),
                endAddress = Helpers.FormatAddress(seg.ObjectRange.End),
                length = Helpers.FormatSize(seg.ObjectRange.Length),
                lengthBytes = (long)seg.ObjectRange.Length,
                committedSize = Helpers.FormatSize(seg.CommittedMemory.Length),
                reservedSize = Helpers.FormatSize(seg.ReservedMemory.Length),
                logicalHeap = seg.SubHeap.Index,
                isLargeObject = seg.Kind == GCSegmentKind.Large,
                isEphemeral = seg.Kind == GCSegmentKind.Ephemeral
            }).ToList();

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "segment_map",
                data = new
                {
                    segments,
                    totalSegments = segments.Count
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }
}
