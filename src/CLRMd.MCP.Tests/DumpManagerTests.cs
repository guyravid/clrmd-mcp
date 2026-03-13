using CLRMd.MCP.Services;
using FluentAssertions;
using Microsoft.Extensions.Logging;
using NSubstitute;

namespace CLRMd.MCP.Tests;

public class DumpManagerTests : IDisposable
{
    private readonly DumpManager _manager;

    public DumpManagerTests()
    {
        var logger = Substitute.For<ILogger<DumpManager>>();
        _manager = new DumpManager(logger);
    }

    [Fact]
    public void ListSessions_Empty_ReturnsEmptyList()
    {
        _manager.ListSessions().Should().BeEmpty();
    }

    [Fact]
    public void GetSession_NonExistentId_ThrowsKeyNotFound()
    {
        var act = () => _manager.GetSession("nonexistent");
        act.Should().Throw<KeyNotFoundException>()
            .WithMessage("*nonexistent*");
    }

    [Fact]
    public void UnloadDump_NonExistentId_ThrowsKeyNotFound()
    {
        var act = () => _manager.UnloadDump("nonexistent");
        act.Should().Throw<KeyNotFoundException>()
            .WithMessage("*nonexistent*");
    }

    [Fact]
    public void LoadDump_NonExistentFile_ThrowsException()
    {
        var act = () => _manager.LoadDump("/nonexistent/path/dump.dmp");
        act.Should().Throw<Exception>();
    }

    [Fact]
    public void LoadDump_InvalidFile_ThrowsException()
    {
        var tempFile = Path.GetTempFileName();
        try
        {
            File.WriteAllText(tempFile, "this is not a dump file");
            var act = () => _manager.LoadDump(tempFile);
            act.Should().Throw<Exception>();
        }
        finally
        {
            File.Delete(tempFile);
        }
    }

    [Fact]
    public void Dispose_CanBeCalledMultipleTimes()
    {
        _manager.Dispose();
        var act = () => _manager.Dispose();
        act.Should().NotThrow();
    }

    [Fact]
    public async Task StartAsync_CreatesTimer()
    {
        await _manager.StartAsync(CancellationToken.None);
        // Should not throw
        await _manager.StopAsync(CancellationToken.None);
    }

    [Fact]
    public void FlushCache_NonExistentId_ThrowsKeyNotFound()
    {
        var act = () => _manager.FlushCache("nonexistent");
        act.Should().Throw<KeyNotFoundException>();
    }

    public void Dispose()
    {
        _manager.Dispose();
    }
}
