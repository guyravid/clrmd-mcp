using System.Text.Json;

namespace CLRMd.MCP.Tools;

internal static class Helpers
{
    private static readonly JsonSerializerOptions JsonOptions = new()
    {
        WriteIndented = true,
        PropertyNamingPolicy = JsonNamingPolicy.CamelCase
    };

    public static string ToJson(object data) => JsonSerializer.Serialize(data, JsonOptions);

    public static string ErrorJson(string message) =>
        ToJson(new { error = message });

    public static ulong ParseAddress(string address)
    {
        var trimmed = address.Trim();
        if (trimmed.StartsWith("0x", StringComparison.OrdinalIgnoreCase))
            trimmed = trimmed[2..];

        if (ulong.TryParse(trimmed, System.Globalization.NumberStyles.HexNumber, null, out var result))
            return result;

        throw new ArgumentException($"Invalid hex address: '{address}'");
    }

    public static string FormatAddress(ulong address) => $"0x{address:X}";

    public static string FormatSize(long bytes)
    {
        return bytes switch
        {
            >= 1024L * 1024 * 1024 => $"{bytes / (1024.0 * 1024 * 1024):F2} GB",
            >= 1024L * 1024 => $"{bytes / (1024.0 * 1024):F2} MB",
            >= 1024L => $"{bytes / 1024.0:F2} KB",
            _ => $"{bytes} B"
        };
    }

    public static string FormatSize(ulong bytes) => FormatSize((long)bytes);
}
