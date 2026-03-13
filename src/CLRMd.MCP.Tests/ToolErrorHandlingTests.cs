using CLRMd.MCP.Services;
using CLRMd.MCP.Tools;
using FluentAssertions;
using Microsoft.Extensions.Logging;
using NSubstitute;

namespace CLRMd.MCP.Tests;

public class ToolErrorHandlingTests : IDisposable
{
    private readonly DumpManager _manager;

    public ToolErrorHandlingTests()
    {
        var logger = Substitute.For<ILogger<DumpManager>>();
        _manager = new DumpManager(logger);
    }

    [Fact]
    public void LoadDump_InvalidPath_ReturnsErrorJson()
    {
        var result = DumpManagementTools.LoadDump(_manager, "/nonexistent/path.dmp");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void UnloadDump_InvalidId_ReturnsErrorJson()
    {
        var result = DumpManagementTools.UnloadDump(_manager, "bad-id");
        result.Should().Contain("\"error\"");
        result.Should().Contain("bad-id");
    }

    [Fact]
    public void ListDumps_NoDumps_ReturnsEmptyList()
    {
        var result = DumpManagementTools.ListDumps(_manager);
        result.Should().Contain("\"count\": 0");
    }

    [Fact]
    public void DumpInfo_InvalidId_ReturnsErrorJson()
    {
        var result = DumpManagementTools.DumpInfo(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void FlushCache_InvalidId_ReturnsErrorJson()
    {
        var result = DumpManagementTools.FlushCache(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void HeapStats_InvalidId_ReturnsErrorJson()
    {
        var result = HeapOverviewTools.HeapStats(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void TypeHistogram_InvalidId_ReturnsErrorJson()
    {
        var result = HeapOverviewTools.TypeHistogram(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void GenerationBreakdown_InvalidId_ReturnsErrorJson()
    {
        var result = HeapOverviewTools.GenerationBreakdown(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void SegmentMap_InvalidId_ReturnsErrorJson()
    {
        var result = HeapOverviewTools.SegmentMap(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void FindObjects_InvalidId_ReturnsErrorJson()
    {
        var result = ObjectAnalysisTools.FindObjects(_manager, "bad-id", "System.String");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void InspectObject_InvalidId_ReturnsErrorJson()
    {
        var result = ObjectAnalysisTools.InspectObject(_manager, "bad-id", "0x1234");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ObjectReferences_InvalidId_ReturnsErrorJson()
    {
        var result = ObjectAnalysisTools.ObjectReferences(_manager, "bad-id", "0x1234");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ReadField_InvalidId_ReturnsErrorJson()
    {
        var result = ObjectAnalysisTools.ReadField(_manager, "bad-id", "0x1234", "_field");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void InspectArray_InvalidId_ReturnsErrorJson()
    {
        var result = ObjectAnalysisTools.InspectArray(_manager, "bad-id", "0x1234");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ListThreads_InvalidId_ReturnsErrorJson()
    {
        var result = ThreadAnalysisTools.ListThreads(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ThreadStack_InvalidId_ReturnsErrorJson()
    {
        var result = ThreadAnalysisTools.ThreadStack(_manager, "bad-id", 1);
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ThreadException_InvalidId_ReturnsErrorJson()
    {
        var result = ThreadAnalysisTools.ThreadException(_manager, "bad-id", 1);
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ThreadpoolStats_InvalidId_ReturnsErrorJson()
    {
        var result = ThreadAnalysisTools.ThreadpoolStats(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ThreadsWithExceptions_InvalidId_ReturnsErrorJson()
    {
        var result = ThreadAnalysisTools.ThreadsWithExceptions(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void FindRoots_InvalidId_ReturnsErrorJson()
    {
        var result = GCRootTools.FindRoots(_manager, "bad-id", "0x1234");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void RootPath_InvalidId_ReturnsErrorJson()
    {
        var result = GCRootTools.RootPath(_manager, "bad-id", "0x1234");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void EnumerateRoots_InvalidId_ReturnsErrorJson()
    {
        var result = GCRootTools.EnumerateRoots(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void TypeDetails_InvalidId_ReturnsErrorJson()
    {
        var result = TypeInspectionTools.TypeDetails(_manager, "bad-id", "System.String");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void TypeFields_InvalidId_ReturnsErrorJson()
    {
        var result = TypeInspectionTools.TypeFields(_manager, "bad-id", "System.String");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void TypeMethods_InvalidId_ReturnsErrorJson()
    {
        var result = TypeInspectionTools.TypeMethods(_manager, "bad-id", "System.String");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void TypeStatics_InvalidId_ReturnsErrorJson()
    {
        var result = TypeInspectionTools.TypeStatics(_manager, "bad-id", "System.String");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void FindType_InvalidId_ReturnsErrorJson()
    {
        var result = TypeInspectionTools.FindType(_manager, "bad-id", "System");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ListModules_InvalidId_ReturnsErrorJson()
    {
        var result = ModuleTools.ListModules(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ListAppdomains_InvalidId_ReturnsErrorJson()
    {
        var result = ModuleTools.ListAppdomains(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ModuleTypes_InvalidId_ReturnsErrorJson()
    {
        var result = ModuleTools.ModuleTypes(_manager, "bad-id", "mscorlib");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void VerifyObject_InvalidId_ReturnsErrorJson()
    {
        var result = HeapIntegrityTools.VerifyObject(_manager, "bad-id", "0x1234");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void VerifyHeap_InvalidId_ReturnsErrorJson()
    {
        var result = HeapIntegrityTools.VerifyHeap(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void DuplicateStrings_InvalidId_ReturnsErrorJson()
    {
        var result = StringAnalysisTools.DuplicateStrings(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void LargeStrings_InvalidId_ReturnsErrorJson()
    {
        var result = StringAnalysisTools.LargeStrings(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void FinalizerQueue_InvalidId_ReturnsErrorJson()
    {
        var result = FinalizerTools.FinalizerQueue(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ListHandles_InvalidId_ReturnsErrorJson()
    {
        var result = HandleTools.ListHandles(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void HandleStats_InvalidId_ReturnsErrorJson()
    {
        var result = HandleTools.HandleStats(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void OomInfo_InvalidId_ReturnsErrorJson()
    {
        var result = MemoryTools.OomInfo(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void ComInterop_InvalidId_ReturnsErrorJson()
    {
        var result = MemoryTools.ComInterop(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    [Fact]
    public void MemoryRegions_InvalidId_ReturnsErrorJson()
    {
        var result = MemoryTools.MemoryRegions(_manager, "bad-id");
        result.Should().Contain("\"error\"");
    }

    public void Dispose()
    {
        _manager.Dispose();
    }
}
