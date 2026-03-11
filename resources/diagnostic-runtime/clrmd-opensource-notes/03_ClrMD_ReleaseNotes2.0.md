# ClrMD 2.0 Release Notes

Source: https://github.com/microsoft/clrmd/blob/main/doc/ReleaseNotes2.0.md  
Last fetched: 2026-03-10

---

## Overview

ClrMD 2.0 is a major rewrite of the internal core. It is **faster**, allows you to **control memory usage**, and is **conditionally thread-safe**, but it has many breaking changes.

ClrMD 1.1 continues to receive critical bug fixes. You are not required to upgrade. New features will only be added to 2.0.

---

## New Features and Improvements

### Memory Usage / Performance

ClrMD has reduced its overall memory usage and improved performance. You can now control what ClrMD caches via `DataTarget.CacheOptions`.

Disabling caches greatly reduces memory usage but also slows the library. Use `ClrRuntime.FlushCachedData()` at any time to empty ClrMD's caches and reclaim memory.

### Thread Safety

If `ClrRuntime.IsThreadSafe` returns `true`, all functions may be called from multiple threads.

Note: `mscordaccore.dll` acquires a global lock around most operations, so running algorithms in parallel rarely improves performance. However, thread-safety makes code significantly easier to write when work must happen on another thread.

### Nullable Reference Types

ClrMD fully implements nullable reference types. You will know exactly which values require null-checking from the library.

### Architectural Overhaul

ClrMD is now much less internally coupled. Most implementation types are now public, allowing you to use them directly or use the `I*Builder` interfaces to mock objects for testing.

### Cache Control

Control the caching behavior:

```csharp
dataTarget.CacheOptions.CacheStackTraces = false; // disable stack trace caching
ClrRuntime runtime = ...;
runtime.FlushCachedData(); // empty all caches
```

---

## Breaking Changes

### CLR Version Support Removed

- **CLR v2** support removed.
- **CLR v4 (prior to 4.5)** support removed.

ClrMD 2.0 supports all .NET Core versions and Desktop .NET 4.5 and beyond. For earlier runtimes, use ClrMD 1.1.

### PDB Reading Removed

PDB reading has been removed. The implementation was buggy and did not support PortablePDBs. Not planned for reimplementation in 2.0.

### `BlockingObjects` Removed

`BlockingObjects` was removed. It was buggy in its initial implementation and never worked reliably. Not planned for reimplementation.

### `SymbolLocator` Partially Removed

ClrMD still supports communicating with a symbol server to locate binaries, but it is no longer intended to be a general-purpose symbol server client.

### `ClrHeap.EnumerateTypes` Removed

This was slow and confusing. Reimplemented as an extension method in `Microsoft.Diagnostics.Runtime.Utilities`:

```
https://github.com/microsoft/clrmd/blob/master/src/Microsoft.Diagnostics.Runtime.Utilities/EnumerateTypesExtension.cs
```

### Static Variable Roots Removed

Static variables are no longer reported as GC roots. They are always reachable but the GC does not consider them roots. Available as an extension in `Microsoft.Diagnostics.Runtime.Utilities`:

```
https://github.com/microsoft/clrmd/blob/master/src/Microsoft.Diagnostics.Runtime.Utilities/StaticRootsExtension.cs
```

### API Surface Changes

Many types were renamed, restructured, or had members moved:

- `DataTarget.LoadCrashDump` → `DataTarget.LoadDump`
- `ClrRuntime.GetHeap()` → `ClrRuntime.Heap` (property)
- `ClrHeap.GetObjectType(addr)` → `ClrObject.Type` (via `ClrObject` struct)
- `ClrHandle` → `GCHeapHandle`
- `ClrThread.BlockingObjects` → Removed
- Thread attachment flags simplified: `suspend: bool` parameter instead of `AttachFlags` enum

---

## Planned (Not Yet Completed in 2.0 RTM)

- **Clean up Exceptions Thrown by ClrMD** — planned but not yet completed.
- **Benchmarks** — ClrMD will provide a reasonable set of benchmarks so you know how much an operation costs. Planned but not yet completed.

---

## Migration from 1.x to 2.0

The same basic surface area exists in 2.0 (with changes), so porting from 1.x requires code changes but is a reasonable amount of work. Key changes:

```csharp
// 1.x
using (DataTarget dt = DataTarget.LoadCrashDump("crash.dmp"))
{
    ClrRuntime runtime = dt.ClrVersions[0].CreateRuntime(@"C:\mscordacwks.dll");
    ClrHeap heap = runtime.GetHeap();
    foreach (ulong addr in heap.EnumerateObjectAddresses())
    {
        ClrType type = heap.GetObjectType(addr);
        ulong size = type.GetSize(addr);
        Console.WriteLine($"{addr:x12} {size} {type.Name}");
    }
}

// 2.0
using (DataTarget dt = DataTarget.LoadDump("crash.dmp"))
{
    ClrRuntime runtime = dt.ClrVersions[0].CreateRuntime();
    ClrHeap heap = runtime.Heap;
    foreach (ClrObject obj in heap.EnumerateObjects())
    {
        if (!obj.IsValid) continue;
        Console.WriteLine($"{obj.Address:x12} {obj.Size} {obj.Type?.Name}");
    }
}
```
