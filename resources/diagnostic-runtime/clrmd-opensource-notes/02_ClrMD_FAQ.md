# ClrMD Frequently Asked Questions (FAQ)

Source: https://github.com/microsoft/clrmd/blob/main/doc/FAQ.md  
Last fetched: 2026-03-10

---

## Platform Support

**Q: What platforms does ClrMD support?**

ClrMD is fully supported on **Windows** and **Linux**. macOS support is in progress with no ETA.

**Q: Does ClrMD work cross-architecture (e.g., debug an x86 dump from an x64 process)?**

No. ClrMD works by loading `mscordacwks.dll` (or `mscordaccore.dll`), which is a native DLL tied to the architecture of the dump being debugged. The C# code calling ClrMD is then tied to the same architecture requirement.

Possible workaround (not built into the API): wrap your ClrMD calls in a separate process and use interprocess communication to relay information.

---

## Live Process Inspection

**Q: Can I inspect a live running process?**

Yes, with important caveats. Use `DataTarget.AttachToProcess(pid, suspend: true)` to attach and suspend the process, or `DataTarget.CreateSnapshotAndAttach(pid)` to take a snapshot.

- **Windows snapshot:** Uses `PssCreateSnapshot` API — fast, in-memory.
- **Linux snapshot:** Creates a temporary coredump on disk, then deletes it on `DataTarget.Dispose()`. Significantly slower.

**Q: Can I attach to my own process?**

`DataTarget.AttachToProcess(Process.GetCurrentProcess().Id, suspend: false)` is **not supported**. Inspecting any running, unsuspended process is not supported in general. Bugs in this scenario will not be fixed.

**Q: I need to inspect a running process without suspending it. What can I do?**

Use `CreateSnapshotAndAttach`. On Windows, `PssCreateSnapshot` only leaves the process suspended briefly. On Linux, the coredump approach is slower but achieves the same result.

**Q: Does attaching to a process with ClrMD interfere with Visual Studio's debugger?**

- A suspended attach (invasive or non-invasive) will cause Visual Studio's managed debugger to hang until you detach.
- `CreateSnapshotAndAttach` does not interfere because it does not leave the process in a debugger-attached state.

---

## Architecture and DAC

**Q: Why do I need the DAC (`mscordacwks.dll`)?**

All .NET debugging is implemented on top of the DAC. The DAC provides a standardized interface for accessing CLR internal data structures. You must have the DAC that matches **both** the CLR version and the architecture of the process/dump you want to inspect.

**Q: Where do I get the matching DAC?**

- If the correct CLR is installed on the current machine, `ClrInfo.LocalDacPath` will be non-null and point to it.
- If `_NT_SYMBOL_PATH` is set (e.g., `https://msdl.microsoft.com/download/symbols`), ClrMD will search it automatically.
- For non-standard or self-built .NET Core runtimes, you must track the DAC yourself and pass its path to `ClrInfo.CreateRuntime(dacPath)`.

---

## Type Enumeration

**Q: How do I enumerate all types in the process?**

`ClrHeap.EnumerateTypes` was removed in ClrMD 2.0 because it was slow and confusing. You can reimplement it yourself or use the extension method from the `Microsoft.Diagnostics.Runtime.Utilities` NuGet package:

Source: https://github.com/microsoft/clrmd/blob/master/src/Microsoft.Diagnostics.Runtime.Utilities/EnumerateTypesExtension.cs

The basic algorithm: walk the heap objects and collect unique `ClrType` references.

---

## Static Variables and Roots

**Q: Why aren't static variables reported as GC roots?**

Static variables are not "roots" in the strictest sense. The GC does not consider them roots — they are always considered reachable, but the GC does not track them as explicit root edges.

ClrMD 1.1 would report static variables as roots because it is convenient for diagnostics. ClrMD 2.0 removed this because it was very slow and did not accurately reflect the runtime's own view.

If you need static variable roots back, use the extension from `Microsoft.Diagnostics.Runtime.Utilities`:

Source: https://github.com/microsoft/clrmd/blob/master/src/Microsoft.Diagnostics.Runtime.Utilities/StaticRootsExtension.cs

---

## Linux-Specific

**Q: How do I get ptrace capabilities to attach to a process on Linux?**

You need `ptrace` capabilities to attach to a target process. Options:

1. Run the inspecting process as **root**.
2. Launch the **target process from the inspecting process** (child process).
3. Set `/proc/sys/kernel/yama/ptrace_scope` to `0` (allows all ptrace attachments — less secure).
4. Use `CAP_SYS_PTRACE` capability on the inspecting binary.

---

## Memory and Performance

**Q: How do I control ClrMD's memory usage?**

Use `DataTarget.CacheOptions` to control what ClrMD caches internally. Disabling caches significantly reduces memory usage but also slows the library down. Call `ClrRuntime.FlushCachedData()` at any time to empty caches and reclaim memory.

Note: After flushing, you must discard all previously obtained ClrMD objects (except `DataTarget` and `ClrRuntime`) and re-request them.

**Q: Is ClrMD thread-safe?**

If `ClrRuntime.IsThreadSafe` returns `true`, all functions may be called from multiple threads. However, because `mscordaccore.dll` acquires a global lock around most operations, running algorithms in parallel typically provides minimal performance improvement.

---

## Nullable Reference Types

**Q: Does ClrMD use nullable reference types?**

Yes (since 2.0). ClrMD fully implements nullable reference types, so you always know exactly which return values require null checks.

---

## Unsupported/Removed Features

| Feature | Status |
|---------|--------|
| `ClrHeap.EnumerateTypes` | Removed in 2.0 (too slow). Available via `Microsoft.Diagnostics.Runtime.Utilities`. |
| Static variable GC roots | Removed in 2.0. Available via `Microsoft.Diagnostics.Runtime.Utilities`. |
| `BlockingObjects` | Removed in 2.0. Was buggy and never worked reliably. Not planned for reimplementation. |
| PDB reading | Removed in 2.0. Was buggy, didn't support PortablePDBs. Not planned for reimplementation. |
| CLR v2 / v4 pre-4.5 | Not supported in 2.0+. Use ClrMD 1.1 for those runtimes. |
| `SymbolLocator` (general-purpose) | Partially removed. ClrMD can still communicate with symbol servers to locate binaries, but is no longer a general-purpose symbol client. |
