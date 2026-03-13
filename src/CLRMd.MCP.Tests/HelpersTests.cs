using CLRMd.MCP.Tools;
using FluentAssertions;

namespace CLRMd.MCP.Tests;

public class HelpersTests
{
    [Theory]
    [InlineData("0x1A2B3C", 0x1A2B3Cul)]
    [InlineData("1A2B3C", 0x1A2B3Cul)]
    [InlineData("0X1a2b3c", 0x1A2B3Cul)]
    [InlineData("0x0", 0ul)]
    [InlineData("  0xFF  ", 0xFFul)]
    public void ParseAddress_ValidHex_ReturnsCorrectValue(string input, ulong expected)
    {
        Helpers.ParseAddress(input).Should().Be(expected);
    }

    [Theory]
    [InlineData("")]
    [InlineData("0xGG")]
    [InlineData("not_hex")]
    public void ParseAddress_InvalidHex_ThrowsArgumentException(string input)
    {
        var act = () => Helpers.ParseAddress(input);
        act.Should().Throw<ArgumentException>();
    }

    [Theory]
    [InlineData(0ul, "0x0")]
    [InlineData(0x1A2B3Cul, "0x1A2B3C")]
    [InlineData(0xFFFFFFFFFFFFFFFFul, "0xFFFFFFFFFFFFFFFF")]
    public void FormatAddress_ReturnsHexWithPrefix(ulong input, string expected)
    {
        Helpers.FormatAddress(input).Should().Be(expected);
    }

    [Theory]
    [InlineData(0L, "0 B")]
    [InlineData(500L, "500 B")]
    [InlineData(1024L, "1.00 KB")]
    [InlineData(1536L, "1.50 KB")]
    [InlineData(1048576L, "1.00 MB")]
    [InlineData(1073741824L, "1.00 GB")]
    public void FormatSize_FormatsCorrectly(long bytes, string expected)
    {
        Helpers.FormatSize(bytes).Should().Be(expected);
    }

    [Fact]
    public void ToJson_ReturnsValidJson()
    {
        var result = Helpers.ToJson(new { foo = "bar", count = 42 });
        result.Should().Contain("\"foo\"");
        result.Should().Contain("\"bar\"");
        result.Should().Contain("42");
    }

    [Fact]
    public void ErrorJson_ContainsErrorKey()
    {
        var result = Helpers.ErrorJson("something went wrong");
        result.Should().Contain("\"error\"");
        result.Should().Contain("something went wrong");
    }
}
