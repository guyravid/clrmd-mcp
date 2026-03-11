# Plan: ClrMD MCP Server — Implementation Plan

## Context

We are building an MCP (Model Context Protocol) server that wraps Microsoft.Diagnostics.Runtime (ClrMD v3.1) to enable LLM-driven .NET memory dump analysis. The server will expose a wide array of ClrMD's capabilities as MCP tools, optimized for LLM consumption — structured, concise, summary-first with drill-down capability.

The existing project scaffold is a .NET 10.0 console app at `src/CLRMd.MCP/CLRMd.MCP/` with placeholder code. The comprehensive API reference is at `resources/diagnostic-runtime/ClrMD-API-Reference.md`.

**Output:** A single plan file at `plans/clrmd-mcp-plan.md` in the project root.

---

## Plan File Content

The plan file to create at `plans/clrmd-mcp-plan.md` will contain the following sections:

---

### A. Technology Stack & Project Structure

**NuGet Packages:**
- `ModelContextProtocol` v1.1.0 — official MCP C# SDK (includes hosting + DI)
- `Microsoft.Diagnostics.Runtime` v3.1.x — ClrMD core
- `Microsoft.Extensions.Hosting` — for `Host.CreateApplicationBuilder` pattern
- `Microsoft.Extensions.Logging` — stderr logging (required: stdout is reserved for MCP JSON-RPC)

**No dependency on `Microsoft.Diagnostics.Runtime.Utilities`** — the Utilities assembly is DbgEng-specific and not needed for dump file analysis.

**Project Structure:**
```
src/CLRMd.MCP/CLRMd.MCP/
├── Program.cs                          — MCP server bootstrap (stdio transport)
├── CLRMd.MCP.csproj                    — project file with NuGet refs
├── Services/
│   ├── DumpManager.cs                  — dump session lifecycle (load/unload/timeout)
│   └── DumpSession.cs                  — single dump session state (DataTarget + ClrRuntime)
└── Tools/
    ├── DumpManagementTools.cs           — load_dump, unload_dump, list_dumps, dump_info
    ├── HeapOverviewTools.cs             — heap_stats, type_histogram, generation_breakdown
    ├── ObjectAnalysisTools.cs           — find_objects, inspect_object, object_references, read_field
    ├── ThreadAnalysisTools.cs           — list_threads, thread_stack, thread_exception, threadpool_stats
    ├── GCRootTools.cs                   — find_roots, root_path, enumerate_roots
    ├── TypeInspectionTools.cs           — type_details, type_fields, type_methods, type_statics
    ├── ModuleTools.cs                   — list_modules, module_types, list_appdomains
    ├── HeapIntegrityTools.cs            — verify_object, verify_heap, check_walkability
    ├── StringAnalysisTools.cs           — duplicate_strings, large_strings
    ├── FinalizerTools.cs                — finalizer_queue, finalizable_objects
    ├── HandleTools.cs                   — list_handles, handle_stats
    └── MemoryTools.cs                   — segment_map, memory_regions, oom_info
```

**Program.cs Pattern:**
```csharp
var builder = Host.CreateApplicationBuilder(args);
builder.Logging.AddConsole(o => o.LogToStandardErrorThreshold = LogLevel.Trace);
builder.Services.AddSingleton<DumpManager>();
builder.Services.AddMcpServer()
    .WithStdioServerTransport()
    .WithToolsFromAssembly();
await builder.Build().RunAsync();
```

**Tool Definition Pattern:**
```csharp
[McpServerToolType]
public class HeapOverviewTools
{
    [McpServerTool, Description("Get heap memory statistics and GC generation breakdown for a loaded dump.")]
    public static string HeapStats(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    { ... }
}
```

Parameters resolved from `IServiceProvider` (like `DumpManager`) are injected, not exposed as tool params.

---

### B. Tool Definitions

#### Category 1: Dump Management

| Tool | Params | Returns | Description |
|------|--------|---------|-------------|
| `load_dump` | `path: string` | session ID, CLR version, architecture, heap walkability | Load a .NET memory dump file |
| `unload_dump` | `dumpId: string` | confirmation | Release a dump and all associated resources |
| `list_dumps` | (none) | list of active sessions with metadata | Show all loaded dumps |
| `dump_info` | `dumpId: string` | CLR version, flavor, DAC info, module count, thread count, heap size summary | Detailed dump metadata |

#### Category 2: Heap Overview

| Tool | Params | Returns | Description |
|------|--------|---------|-------------|
| `heap_stats` | `dumpId` | total objects, total size, per-generation counts/sizes, free space, LOH/POH sizes, sub-heap count | High-level heap statistics |
| `type_histogram` | `dumpId`, `top?: int (default 30)`, `minCount?: int`, `minSize?: long`, `nameFilter?: string` | sorted list of types by total size with count | Type histogram (most impactful types) |
| `generation_breakdown` | `dumpId` | per-generation object count, size, segment count | GC generation analysis |
| `segment_map` | `dumpId` | list of segments with kind, address range, committed/reserved, object count | Memory segment layout |

#### Category 3: Object Analysis

| Tool | Params | Returns | Description |
|------|--------|---------|-------------|
| `find_objects` | `dumpId`, `typeName: string`, `maxResults?: int (default 50)` | list of addresses, sizes, field previews | Find objects by type name (substring match) |
| `inspect_object` | `dumpId`, `address: string` (hex) | type, size, generation, all fields with values, sync block info | Detailed object inspection |
| `object_references` | `dumpId`, `address: string`, `maxDepth?: int (default 1)`, `maxResults?: int (default 50)` | tree of referenced objects with field names | Walk object reference graph |
| `read_field` | `dumpId`, `address: string`, `fieldPath: string` | field value, type, offset | Read specific field (supports dot-notation path like `_items._array`) |
| `inspect_array` | `dumpId`, `address: string`, `start?: int (default 0)`, `count?: int (default 50)` | array length, rank, element type, element values | Array element inspection |

#### Category 4: Thread & Stack Analysis

| Tool | Params | Returns | Description |
|------|--------|---------|-------------|
| `list_threads` | `dumpId` | thread list with ID, OS ID, state flags, exception presence, lock count, kind (GC/finalizer/TP/etc.) | All managed threads |
| `thread_stack` | `dumpId`, `threadId: int` | stack frames with method signatures, IL offset, instruction pointer | Thread stack trace |
| `thread_exception` | `dumpId`, `threadId: int` | exception type, message, HResult, inner chain, stack trace | Exception on thread |
| `threadpool_stats` | `dumpId` | min/max/active/idle workers, completion ports, CPU utilization, portable vs windows TP | Thread pool diagnostics |
| `threads_with_exceptions` | `dumpId` | filtered thread list showing only threads with active exceptions | Quick exception finder |

#### Category 5: GC Root Analysis

| Tool | Params | Returns | Description |
|------|--------|---------|-------------|
| `find_roots` | `dumpId`, `address: string`, `maxResults?: int (default 20)` | list of roots with kind, address, path chain to object | Why is this object alive? |
| `root_path` | `dumpId`, `address: string`, `fromAddress?: string` | chain of objects from root/source to target | Specific root path |
| `enumerate_roots` | `dumpId`, `kind?: string`, `maxResults?: int (default 100)` | roots filtered by kind (stack/static/handle/finalizer) | All GC roots |

#### Category 6: Type Inspection

| Tool | Params | Returns | Description |
|------|--------|---------|-------------|
| `type_details` | `dumpId`, `typeName: string` | full type info: name, base type, interfaces, size, flags, method table | Type metadata |
| `type_fields` | `dumpId`, `typeName: string` | instance + static fields with types, offsets, sizes | Type field layout |
| `type_methods` | `dumpId`, `typeName: string`, `nameFilter?: string` | methods with signatures, compilation type (JIT/NGEN/R2R) | Type method list |
| `type_statics` | `dumpId`, `typeName: string` | static field values (per AppDomain) | Static field values |
| `find_type` | `dumpId`, `namePattern: string` | matching type names with method tables | Search types by name pattern |

#### Category 7: Module & AppDomain

| Tool | Params | Returns | Description |
|------|--------|---------|-------------|
| `list_modules` | `dumpId` | modules with name, assembly, address, size, dynamic flag | All loaded modules |
| `list_appdomains` | `dumpId` | AppDomains with name, ID, module count | AppDomain list |
| `module_types` | `dumpId`, `moduleName: string`, `nameFilter?: string`, `maxResults?: int (default 100)` | types defined in module | Types in a module |

#### Category 8: Heap Integrity

| Tool | Params | Returns | Description |
|------|--------|---------|-------------|
| `verify_object` | `dumpId`, `address: string` | corruption details if any, or "valid" | Check single object integrity |
| `verify_heap` | `dumpId`, `maxErrors?: int (default 100)` | list of corrupted objects with corruption kind | Scan heap for corruption |

#### Category 9: Specialized Analysis

| Tool | Params | Returns | Description |
|------|--------|---------|-------------|
| `duplicate_strings` | `dumpId`, `minCount?: int (default 5)`, `maxResults?: int (default 50)` | strings with duplicate count, total wasted bytes | Find duplicate string waste |
| `large_strings` | `dumpId`, `minLength?: int (default 1000)`, `maxResults?: int (default 50)` | large strings with length, preview (truncated) | Find large strings |
| `finalizer_queue` | `dumpId`, `maxResults?: int (default 50)` | objects pending finalization with type and size | Finalizer queue contents |
| `list_handles` | `dumpId`, `kind?: string`, `maxResults?: int (default 100)` | GC handles with kind, target type, address | GC handle table |
| `handle_stats` | `dumpId` | handle count by kind, pinned object count | Handle distribution summary |
| `oom_info` | `dumpId` | OOM reason, failure details, allocation size, available memory | Out-of-memory diagnostics (if available) |
| `com_interop` | `dumpId`, `maxResults?: int (default 50)` | CCWs and RCWs with ref counts, interface lists | COM interop diagnostics |

**Total: ~35 tools across 9 categories.**

---

### C. In-Memory Dump Management (Detailed)

#### C.1 Dump Session State Machine

```
                  load_dump()
    [Empty] ─────────────────────► [Loaded]
                                      │
                                      │  (any tool call resets inactivity timer)
                                      │
                                      ├──── unload_dump() ────► [Disposed]
                                      │
                                      ├──── inactivity timeout ──► [Disposed]
                                      │
                                      └──── MCP session end ──► [Disposed]
```

#### C.2 DumpSession Class Design

```csharp
class DumpSession : IDisposable
{
    public string Id { get; }              // GUID-based session ID
    public string FilePath { get; }        // Original dump file path
    public DataTarget DataTarget { get; }  // IDisposable — holds file lock
    public ClrRuntime Runtime { get; }     // IDisposable — holds DAC resources
    public ClrHeap Heap { get; }           // Convenience accessor
    public DateTime LoadedAt { get; }
    public DateTime LastAccessedAt { get; set; }  // Updated on every tool call
    public long EstimatedMemoryBytes { get; }     // Rough memory usage estimate

    public void TouchActivity() => LastAccessedAt = DateTime.UtcNow;

    public void Dispose()
    {
        Runtime?.Dispose();
        DataTarget?.Dispose();
    }
}
```

#### C.3 DumpManager Class Design

```csharp
class DumpManager : IDisposable, IHostedService
{
    private readonly ConcurrentDictionary<string, DumpSession> _sessions;
    private readonly Timer _inactivityTimer;

    // Configuration
    private const int MaxConcurrentDumps = 3;
    private const int InactivityTimeoutMinutes = 30;
    private const int TimerCheckIntervalSeconds = 60;
    private const long MaxTotalMemoryBytes = 4L * 1024 * 1024 * 1024; // 4GB

    public DumpSession LoadDump(string path) { ... }
    public void UnloadDump(string id) { ... }
    public DumpSession GetSession(string id) { ... }  // throws if not found, touches activity
    public IReadOnlyList<DumpSession> ListSessions() { ... }

    // IHostedService — starts/stops inactivity timer
    // IDisposable — disposes all sessions on shutdown
}
```

#### C.4 Guaranteed Cleanup Strategies

1. **Normal unload:** `unload_dump` tool explicitly disposes the session.

2. **Inactivity timeout:** A `Timer` fires every 60 seconds, checking `LastAccessedAt` against a configurable timeout (default 30 minutes). Sessions exceeding the timeout are disposed and removed. The timer runs on `DumpManager` which implements `IHostedService` to start/stop with the application.

3. **MCP session end / process exit:** `DumpManager` implements `IDisposable`. The .NET Generic Host calls `Dispose` on all registered services during shutdown. This covers:
   - Normal process exit
   - SIGTERM / SIGINT
   - `CancellationToken` cancellation from the host

4. **Finalizer safety net:** `DumpSession` implements a destructor (`~DumpSession()`) that calls `Dispose()` as a last-resort safety net, in case the normal disposal path is bypassed. This is a fallback only — deterministic disposal via the above paths is the primary mechanism.

5. **`AppDomain.ProcessExit` hook:** Register a handler on `AppDomain.CurrentDomain.ProcessExit` that disposes the `DumpManager`. This catches scenarios where the host's graceful shutdown doesn't run (e.g., `Environment.Exit()` called from deep in a call stack).

6. **`Console.CancelKeyPress` hook:** Trap Ctrl+C to ensure graceful disposal before exit.

#### C.5 Edge Cases and Mitigations

| Edge Case | Mitigation |
|-----------|------------|
| **MCP server process crash (SIGKILL, OOM kill)** | No code runs — dump files become unlocked when the OS reclaims the process's file handles. No data corruption risk since dumps are read-only. |
| **Client disconnect without cleanup** | Inactivity timer will dispose sessions after 30 minutes. The MCP transport layer (stdio) will detect pipe closure and trigger host shutdown. |
| **Multiple dumps loaded simultaneously** | Cap at `MaxConcurrentDumps` (default 3). Return clear error if limit exceeded. Each session is independent with its own `DataTarget`/`ClrRuntime`. |
| **Very large dumps (>10GB)** | Use conservative `CacheOptions` (disable method/stack caching). Monitor `GC.GetTotalMemory()` and warn when approaching `MaxTotalMemoryBytes`. Offer `FlushCachedData()` via a `flush_cache` tool. Pagination on all enumeration tools. |
| **Corrupted / partial dumps** | `DataTarget.LoadDump()` throws on invalid files — catch and return user-friendly error. `heap.CanWalkHeap` checked on load and reported. Tools that walk the heap guard against `!IsValid` objects. |
| **Architecture mismatch** | `ClrInfo.CreateRuntime()` throws if DAC architecture doesn't match. Catch and report: "This dump was created on x86 but the MCP server is running as x64. The server must match the dump architecture." |
| **DAC file not found** | `CreateRuntime()` throws if DAC can't be located. Advise user to set `_NT_SYMBOL_PATH` or provide DAC path. |
| **Concurrent tool calls on same dump** | ClrMD's DAC takes a global lock — concurrent calls are safe but serialize internally. No additional locking needed. |
| **Stack trace infinite loop** | All `EnumerateStackTrace()` calls wrapped with max iteration guard (1000 frames) and `StackPointer` progress check. |
| **Heap walk during mid-GC dump** | Check `CanWalkHeap` on load. If false, warn user but allow partial analysis. Tools that walk objects include `IsValid` checks. |
| **Duplicate dump load** | Check if the same file path is already loaded. If so, return the existing session ID instead of loading again. |

#### C.6 Memory Budget Management

```csharp
// On dump load:
var cacheOptions = new CacheOptions
{
    CacheTypes = true,          // Always cache — types are reused constantly
    CacheFields = true,         // Always cache — field access is common
    CacheMethods = false,       // Disable — methods are rarely inspected in bulk
    CacheStackTraces = false,   // Disable — re-read on demand, saves memory
    CacheStackRoots = false,    // Disable — expensive, rarely reused
    MaxDumpCacheSize = 512 * 1024 * 1024  // 512MB per dump
};
```

Expose a `flush_cache` tool that calls `runtime.FlushCachedData()` for manual memory reclamation.

---

### D. LLM-Optimization Strategies

#### D.1 Summary-First, Drill-Down-Second

Every tool returns a structured summary first. Large result sets require explicit drill-down with address-based follow-up calls.

Example flow:
1. `heap_stats` → "142,000 objects, 890MB total, Gen2 is 85% of heap"
2. `type_histogram` → "Top types by size: `byte[]` 340MB (12K instances), `string` 180MB (95K instances)..."
3. `find_objects typeName="MyApp.Cache"` → "Found 3 instances at 0x1A2B3C, 0x4D5E6F, 0x7A8B9C"
4. `inspect_object address="0x1A2B3C"` → full field layout with values

#### D.2 Structured JSON Responses

All tools return JSON with consistent structure:
```json
{
  "dumpId": "abc-123",
  "tool": "heap_stats",
  "data": { ... },
  "pagination": { "returned": 50, "total": 142000, "hasMore": true },
  "warnings": ["Heap was mid-GC — results may be partial"]
}
```

#### D.3 Pagination

All enumeration tools accept `maxResults` (default varies by tool, typically 30-100). Results include a `total` count and `hasMore` flag. Object lists include addresses for direct follow-up.

#### D.4 Address Formatting

All addresses formatted as hex strings with `0x` prefix for readability and easy copy-paste into follow-up tool calls. Accept hex input with or without `0x` prefix.

#### D.5 Type Name Handling

`find_objects` and `find_type` support substring matching (case-insensitive) to handle the LLM not knowing exact type names. Results include full qualified names for precise follow-up.

#### D.6 Pre-Computed Insights

`dump_info` includes quick-glance diagnostics:
- Threads with exceptions (count)
- Finalizer queue depth
- Pinned object count
- Whether heap is walkable
- LOH/POH size warnings if disproportionate

---

### E. Error Handling

| Scenario | Response |
|----------|----------|
| Dump not loaded | `{"error": "No dump loaded with ID 'xyz'. Use list_dumps to see active sessions."}` |
| Invalid address | `{"error": "Address '0xBAD' does not point to a valid object on the managed heap."}` |
| Type not found | `{"error": "No type matching 'FooBar' found. Use find_type with a broader pattern."}` |
| Operation timeout | Cancel via `CancellationToken` after configurable timeout (default 60s for heap walks, 10s for point queries). Return partial results with warning. |
| Corrupted heap | Return available data with `"warnings": ["Heap corruption detected — results may be incomplete"]` |
| Architecture mismatch | Clear error with explanation of the constraint and what architecture the dump requires |

---

### F. Implementation Order

**Phase 1 — Foundation (must-have):**
1. `Program.cs` — MCP server bootstrap with stdio transport
2. `DumpManager` + `DumpSession` — lifecycle management with inactivity timer
3. `DumpManagementTools` — load/unload/list/info
4. `HeapOverviewTools` — heap_stats, type_histogram
5. `ThreadAnalysisTools` — list_threads, thread_stack, thread_exception

**Phase 2 — Core Analysis:**
6. `ObjectAnalysisTools` — find_objects, inspect_object, object_references, read_field
7. `GCRootTools` — find_roots, root_path
8. `TypeInspectionTools` — type_details, type_fields, find_type

**Phase 3 — Advanced:**
9. `StringAnalysisTools` — duplicate_strings, large_strings
10. `FinalizerTools` — finalizer_queue
11. `HandleTools` — list_handles, handle_stats
12. `HeapIntegrityTools` — verify_object, verify_heap
13. `ModuleTools` — list_modules, list_appdomains
14. `MemoryTools` — segment_map, oom_info, com_interop

**Phase 4 — Polish:**
15. Docker configuration updates
16. Error messages and edge case hardening
17. Documentation

---

### G. Files to Modify/Create

| File | Action | Description |
|------|--------|-------------|
| `plans/clrmd-mcp-plan.md` | **Create** | This plan document |
| `src/CLRMd.MCP/CLRMd.MCP/CLRMd.MCP.csproj` | Modify | Add NuGet refs |
| `src/CLRMd.MCP/CLRMd.MCP/Program.cs` | Modify | MCP server bootstrap |
| `src/CLRMd.MCP/CLRMd.MCP/Services/DumpManager.cs` | Create | Dump lifecycle |
| `src/CLRMd.MCP/CLRMd.MCP/Services/DumpSession.cs` | Create | Session state |
| `src/CLRMd.MCP/CLRMd.MCP/Tools/*.cs` | Create | All tool classes (~12 files) |

---

### H. Verification

1. **Build:** `dotnet build src/CLRMd.MCP/CLRMd.MCP/CLRMd.MCP.csproj` compiles without errors
2. **Smoke test:** Run the MCP server, send a `tools/list` request via stdin, verify all tools appear with correct schemas
3. **Load test:** Load a real .NET dump via `load_dump`, run `heap_stats`, `list_threads`, `type_histogram`
4. **Cleanup test:** Load a dump, wait for inactivity timeout, verify file is unlocked
5. **Edge case test:** Attempt to load a non-existent file, an invalid file, exceed max concurrent dumps — verify clean error messages
