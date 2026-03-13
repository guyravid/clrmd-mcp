using Microsoft.Diagnostics.Runtime;

namespace CLRMd.MCP.Services;

public sealed class DumpSession : IDisposable
{
    public string Id { get; }
    public string FilePath { get; }
    public DataTarget DataTarget { get; }
    public ClrRuntime Runtime { get; }
    public ClrHeap Heap => Runtime.Heap;
    public DateTime LoadedAt { get; }
    public DateTime LastAccessedAt { get; private set; }
    public long EstimatedMemoryBytes { get; }

    private bool _disposed;

    public DumpSession(string id, string filePath, DataTarget dataTarget, ClrRuntime runtime)
    {
        Id = id;
        FilePath = filePath;
        DataTarget = dataTarget;
        Runtime = runtime;
        LoadedAt = DateTime.UtcNow;
        LastAccessedAt = DateTime.UtcNow;

        long estimate = 0;
        try
        {
            var fileInfo = new FileInfo(filePath);
            if (fileInfo.Exists)
                estimate = fileInfo.Length / 4;
        }
        catch
        {
            // ignore
        }
        EstimatedMemoryBytes = estimate;
    }

    public void TouchActivity() => LastAccessedAt = DateTime.UtcNow;

    public void Dispose()
    {
        if (_disposed) return;
        _disposed = true;
        Runtime?.Dispose();
        DataTarget?.Dispose();
    }

    ~DumpSession()
    {
        Dispose();
    }
}
