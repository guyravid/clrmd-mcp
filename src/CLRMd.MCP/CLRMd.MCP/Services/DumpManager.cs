using System.Collections.Concurrent;
using System.Text.Json;
using Microsoft.Diagnostics.Runtime;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;

namespace CLRMd.MCP.Services;

public sealed class DumpManager : IHostedService, IDisposable
{
    private readonly ConcurrentDictionary<string, DumpSession> _sessions = new();
    private Timer? _inactivityTimer;
    private readonly ILogger<DumpManager> _logger;
    private bool _disposed;

    public const int MaxConcurrentDumps = 3;
    public const int InactivityTimeoutMinutes = 30;
    private const int TimerCheckIntervalSeconds = 60;
    public const long MaxTotalMemoryBytes = 4L * 1024 * 1024 * 1024;

    public DumpManager(ILogger<DumpManager> logger)
    {
        _logger = logger;
        AppDomain.CurrentDomain.ProcessExit += OnProcessExit;
    }

    public DumpSession LoadDump(string path)
    {
        var fullPath = Path.GetFullPath(path);

        var existing = _sessions.Values.FirstOrDefault(s =>
            string.Equals(s.FilePath, fullPath, StringComparison.OrdinalIgnoreCase));
        if (existing != null)
        {
            existing.TouchActivity();
            return existing;
        }

        if (_sessions.Count >= MaxConcurrentDumps)
            throw new InvalidOperationException(
                $"Maximum concurrent dumps ({MaxConcurrentDumps}) reached. Unload a dump first.");

        var totalMemory = _sessions.Values.Sum(s => s.EstimatedMemoryBytes);
        if (totalMemory > MaxTotalMemoryBytes)
            throw new InvalidOperationException(
                "Total memory budget exceeded. Unload a dump or call flush_cache.");

        var cacheOptions = new CacheOptions
        {
            CacheTypes = true,
            CacheFields = true,
            CacheMethods = false,
            CacheStackTraces = false,
            CacheStackRoots = false,
            MaxDumpCacheSize = 512 * 1024 * 1024
        };

        DataTarget? dataTarget = null;
        ClrRuntime? runtime = null;
        try
        {
            dataTarget = DataTarget.LoadDump(fullPath, cacheOptions);

            var clrInfo = dataTarget.ClrVersions.FirstOrDefault()
                ?? throw new InvalidOperationException(
                    "No CLR version found in dump. This may not be a managed .NET dump.");

            runtime = clrInfo.CreateRuntime();
            var id = Guid.NewGuid().ToString("N")[..8];
            var session = new DumpSession(id, fullPath, dataTarget, runtime);

            if (!_sessions.TryAdd(id, session))
            {
                session.Dispose();
                throw new InvalidOperationException("Failed to register dump session.");
            }

            _logger.LogInformation("Loaded dump {Path} as session {Id}", fullPath, id);
            return session;
        }
        catch
        {
            runtime?.Dispose();
            dataTarget?.Dispose();
            throw;
        }
    }

    public void UnloadDump(string id)
    {
        if (_sessions.TryRemove(id, out var session))
        {
            _logger.LogInformation("Unloading dump session {Id}", id);
            session.Dispose();
        }
        else
        {
            throw new KeyNotFoundException($"No dump loaded with ID '{id}'. Use list_dumps to see active sessions.");
        }
    }

    public DumpSession GetSession(string id)
    {
        if (_sessions.TryGetValue(id, out var session))
        {
            session.TouchActivity();
            return session;
        }

        throw new KeyNotFoundException($"No dump loaded with ID '{id}'. Use list_dumps to see active sessions.");
    }

    public IReadOnlyList<DumpSession> ListSessions() => _sessions.Values.ToList().AsReadOnly();

    public void FlushCache(string id)
    {
        var session = GetSession(id);
        if (session.Runtime.CanFlushData)
            session.Runtime.FlushCachedData();
    }

    private void CheckInactiveSessions(object? state)
    {
        var cutoff = DateTime.UtcNow.AddMinutes(-InactivityTimeoutMinutes);
        foreach (var kvp in _sessions)
        {
            if (kvp.Value.LastAccessedAt < cutoff)
            {
                if (_sessions.TryRemove(kvp.Key, out var session))
                {
                    _logger.LogInformation("Session {Id} timed out after inactivity", kvp.Key);
                    session.Dispose();
                }
            }
        }
    }

    private void OnProcessExit(object? sender, EventArgs e) => Dispose();

    public Task StartAsync(CancellationToken cancellationToken)
    {
        _inactivityTimer = new Timer(
            CheckInactiveSessions,
            null,
            TimeSpan.FromSeconds(TimerCheckIntervalSeconds),
            TimeSpan.FromSeconds(TimerCheckIntervalSeconds));
        return Task.CompletedTask;
    }

    public Task StopAsync(CancellationToken cancellationToken)
    {
        Dispose();
        return Task.CompletedTask;
    }

    public void Dispose()
    {
        if (_disposed) return;
        _disposed = true;

        _inactivityTimer?.Dispose();
        _inactivityTimer = null;

        foreach (var kvp in _sessions)
        {
            if (_sessions.TryRemove(kvp.Key, out var session))
                session.Dispose();
        }

        AppDomain.CurrentDomain.ProcessExit -= OnProcessExit;
    }
}
