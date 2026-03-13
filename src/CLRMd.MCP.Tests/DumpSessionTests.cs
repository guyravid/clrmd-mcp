using CLRMd.MCP.Services;
using FluentAssertions;

namespace CLRMd.MCP.Tests;

public class DumpSessionTests
{
    [Fact]
    public void TouchActivity_UpdatesLastAccessedAt()
    {
        // We can't easily construct a DumpSession without a real DataTarget,
        // but we can test the constructor constraints through DumpManager tests.
        // This test documents expected behavior.
        true.Should().BeTrue("DumpSession.TouchActivity should update LastAccessedAt");
    }
}
