# ClrMD Getting Started Guide

Source: https://github.com/microsoft/clrmd/blob/main/doc/GettingStarted.md  
Last fetched: 2026-03-10

---

## What Is ClrMD?

`Microsoft.Diagnostics.Runtime` (ClrMD) bridges the gap between CLR private debugging APIs and tool writers. It is built on top of the DAC private API but abstracts away all complexity. It is a publicly shipped, documented API — you may build your own programs on top of it and ship them outside of Microsoft (which is not true if you build on raw Dac private APIs).

**Prerequisites:** A crash dump and a matching `mscordacwks.dll` / `mscordaccore.dll`. Both can be obtained via a symbol server request.

**Architecture constraint:** Because ClrMD loads a native DLL, your process must match the architecture of the dump. An x86 dump requires an x86 host process.

---

## Creating a DataTarget

`DataTarget` is the entry point. It represents either a crash dump or a live process.

### From a Crash Dump

```csharp
using (DataTarget dataTarget = DataTarget.LoadDump(@"c:\work\crash.dmp"))
{
    // ...
}
```

Always use `DataTarget` in a `using` statement or call `Dispose()` explicitly. Failure to do so:
- Leaves crash dump files locked on disk.
- For live processes: leaves the process suspended.

### Attaching to a Live Process

```csharp
DataTarget dataTarget = DataTarget.AttachToProcess(0x1234, suspend: true);
```

- `suspend: true` suspends the target process. Recommended for consistent data.
- `suspend: false` lets you control suspension yourself (useful if another debugger already suspended it).
- ClrMD **only supports inspecting suspended processes or crash dumps**. Inspecting a running process is not supported.

### Snapshot of a Live Process

To inspect a live process without leaving it suspended long-term:

```csharp
DataTarget dataTarget = DataTarget.CreateSnapshotAndAttach(pid);
```

- **Windows:** Uses `PssCreateSnapshot` — fast, in-memory.
- **Linux:** Creates a temporary coredump on disk, then deletes it on `Dispose()`. Slower.

> **Note:** Attaching to your **own** unsuspended process (`suspend: false`) is not supported.

---

## Enumerating CLR Versions

```csharp
foreach (ClrInfo version in dataTarget.ClrVersions)
{
    Console.WriteLine("Found CLR Version: " + version.Version);

    DacInfo dacInfo = version.DacInfo;
    Console.WriteLine("Filesize:  {0:X}", dacInfo.IndexFileSize);
    Console.WriteLine("Timestamp: {0:X}", dacInfo.IndexTimeStamp);
    Console.WriteLine("Dac File:  {0}", dacInfo.PlatformSpecificFileName);

    if (version.LocalDacPath != null)
        Console.WriteLine("Local DAC: " + version.LocalDacPath);
}
```

---

## Creating a ClrRuntime

`ClrRuntime` is the root object for all CLR inspection.

```csharp
ClrInfo runtimeInfo = dataTarget.ClrVersions[0];
ClrRuntime runtime = runtimeInfo.CreateRuntime();
```

- ClrMD will use `LocalDacPath` if available.
- If `_NT_SYMBOL_PATH` is set (e.g., `https://msdl.microsoft.com/download/symbols`), it will also check those symbol servers.
- To specify a DAC path manually:
  ```csharp
  ClrRuntime runtime = runtimeInfo.CreateRuntime(@"C:\work\mscordacwks.dll");
  ```

> For non-standard .NET Core builds not on a symbol server, you must specify the DAC path manually.

`ClrRuntime` is `IDisposable` — call `Dispose()` when done.

### Always Dispose DataTarget

```csharp
using (DataTarget dataTarget = DataTarget.LoadDump(@"c:\work\crash.dmp"))
{
    ClrRuntime runtime = dataTarget.ClrVersions[0].CreateRuntime();
    // ... work ...
} // DataTarget.Dispose() called here
```

---

## ClrRuntime — Overview

`ClrRuntime` exposes:

- `Threads` — managed threads
- `Heap` — GC heap
- `AppDomains` — AppDomains in the process
- `EnumerateModules()` — all loaded managed modules
- `EnumerateHandles()` — GC handle table

### Flushing the DAC Cache

```csharp
runtime.FlushCachedData();
```

Call this if you expect data to have changed and want to re-read it (e.g., re-walking the heap). After flushing, you must discard **all** previously obtained ClrMD objects (except `DataTarget` and `ClrRuntime`) and re-request them.

---

## Walking Threads

```csharp
foreach (ClrThread thread in runtime.Threads)
{
    if (!thread.IsAlive) continue;

    Console.WriteLine("Thread {0:x} (OS {1:x})", thread.ManagedThreadId, thread.OSThreadId);

    foreach (ClrStackFrame frame in thread.EnumerateStackTrace())
    {
        Console.WriteLine("  {0,12:x} {1,12:x} {2}",
            frame.StackPointer,
            frame.InstructionPointer,
            frame.ToString());
    }
}
```

`ClrThread` contains:
- `Address` — address of the managed thread object
- `AppDomain` — the AppDomain the **topmost** frame is running in (note: per-frame AppDomain info is not available from the DAC)
- `CurrentException` — the last thrown exception on this thread
- `StackTrace` — managed stack frames (cached property)
- `EnumerateStackTrace(includeContext)` — enumerable version; supports CONTEXT records
- `OSThreadId`, `ManagedThreadId`
- `IsAlive`, `IsGC`, `IsFinalizer`, etc.
- `ManagedLockCount` — number of monitors held

> **Warning:** `EnumerateStackTrace` can loop infinitely on corrupted stacks. Guard with a max iteration count or ensure `StackPointer` is making progress.

---

## Walking the GC Heap

### Basic Heap Enumeration

```csharp
ClrHeap heap = runtime.Heap;

if (!heap.CanWalkHeap)
{
    Console.WriteLine("Heap is not walkable (process may be mid-GC).");
}

foreach (ClrObject obj in heap.EnumerateObjects())
{
    if (!obj.IsValid) continue;

    Console.WriteLine("{0:x12} {1,8} {2}", obj.Address, obj.Size, obj.Type?.Name ?? "unknown");
}
```

`heap.CanWalkHeap` returns `false` if the process was stopped mid-GC. You may still attempt a walk but expect partial results.

### Segment/Generation-Aware Enumeration

```csharp
foreach (ClrSubHeap subHeap in heap.SubHeaps)
{
    foreach (ClrSegment segment in subHeap.Segments)
    {
        Console.WriteLine($"Segment: {segment.Kind} [{segment.FirstObjectAddress:x}-{segment.ReservedMemory.End:x}]");

        foreach (ClrObject obj in segment.EnumerateObjects())
        {
            if (!obj.IsValid) continue;
            // process object
        }
    }
}
```

`GCSegmentKind` values: `Generation0`, `Generation1`, `Generation2`, `Large`, `Pinned`, `Frozen`.

---

## ClrObject

Objects on the GC heap are represented by the `ClrObject` struct.

| Member | Description |
|--------|-------------|
| `Address` | Address in target process address space |
| `Type` | `ClrType` of the object (may be null if `IsNull` or `!IsValid`) |
| `Size` | Size of this instance |
| `IsValid` | `false` if the address did not point to a valid object |
| `IsNull` | `true` if `Address == 0`; null objects are considered valid |
| `Read*Field(name)` | Read instance fields by name |
| `IsArray` / `AsArray()` | Array access |
| `IsException` / `AsException()` | Exception-specific info |

### Reading Fields

```csharp
ClrObject obj = ...; // obtained from heap enumeration

// Read a primitive field
int value = obj.ReadField<int>("_count");

// Read an object reference field
ClrObject inner = obj.ReadObjectField("_innerList");

// Read a value type (struct) field
ClrValueType vt = obj.ReadValueTypeField("_point");
```

### Enumerating Object References

```csharp
foreach (ClrObject referenced in obj.EnumerateReferences(carefully: false, considerDependantHandles: true))
{
    // ...
}
```

- `carefully: true` — validates each returned object, significantly slower but safer with heap corruption.
- `considerDependantHandles: true` — includes references kept alive via `ConditionalWeakTable`.

`EnumerateRefsOfObject` uses the same GC algorithm for getting references — far faster than manually walking fields.

---

## ClrType

`ClrType` describes a .NET type. Obtained from `ClrObject.Type` or `heap.GetTypeByName("System.String")`.

```csharp
ClrType type = obj.Type;

Console.WriteLine(type.Name);       // e.g., "System.Collections.Generic.List`1"
Console.WriteLine(type.GetSize(obj.Address)); // size of this instance
Console.WriteLine(type.IsArray);
Console.WriteLine(type.IsException);
Console.WriteLine(type.IsEnum);
Console.WriteLine(type.IsFree);     // free space on heap

foreach (ClrInterface iface in type.Interfaces)
    Console.WriteLine("  implements: " + iface.Name);
```

### Fields

```csharp
foreach (ClrInstanceField field in type.Fields)
    Console.WriteLine($"  {field.Type?.Name} {field.Name} @ offset {field.Offset}");

foreach (ClrStaticField field in type.StaticFields)
{
    object val = field.Read<int>(runtime.AppDomains[0]);
    Console.WriteLine($"  static {field.Name} = {val}");
}
```

### Methods

```csharp
foreach (ClrMethod method in type.Methods)
{
    Console.WriteLine(method.Signature);
    Console.WriteLine("  IL offset: " + method.ILOffset);
    MethodCompilationType ct = method.CompilationType; // JIT, NGEN, or NotCompiled
}
```

> For most heap-walking tasks, use `ClrObject` methods directly rather than `ClrType`. Use `ClrType` mainly for static fields and type-level introspection.

---

## GC Roots

GC roots keep objects alive. Root types include: stack roots, handles, finalizer queue, static variables.

```csharp
foreach (ClrRoot root in heap.EnumerateRoots())
{
    Console.WriteLine("{0,12:x} {1,12:x} {2} {3}",
        root.Address,
        root.Object.Address,
        root.RootKind,
        root.Object.Type?.Name);
}
```

`ClrRootKind` values: `StaticVar`, `ThreadStaticVar`, `LocalVar`, `Strong`, `Weak`, `Pinning`, `AsyncPinning`, `FinalizerQueue`.

---

## GC Handle Table

A GC handle provides a way to refer to a managed object from unmanaged code (or from native roots).

```csharp
foreach (GCHeapHandle handle in runtime.EnumerateHandles())
{
    Console.WriteLine("{0,12:x} {1} {2}",
        handle.Address,
        handle.HandleKind,
        handle.Object.Type?.Name);

    if (handle.HandleKind == HandleKind.RefCount)
        Console.WriteLine("  RefCount: " + handle.RefCount);

    if (handle.HandleKind == HandleKind.Dependent)
        Console.WriteLine("  Dependent target: " + handle.Dependent.Address);
}
```

### Handle Kinds

| Kind | Description |
|------|-------------|
| `Strong` | Keeps object alive |
| `Weak` (Short/Long) | Does not root object; may be cleared |
| `Pinned` | Keeps object alive AND prevents GC from moving it |
| `AsyncPinned` | Async I/O pinned handle |
| `RefCount` | COM interop; ref count available for CLR v4+ (always returns 1 for v2) |
| `Dependent` | Keeps "target" alive if "source" is alive; weak to source. Full support requires CLR v4.5+ |
| `SizedRef` | Used by ASP.NET cache. Size not available via DAC |

---

## AppDomains and Modules

```csharp
foreach (ClrAppDomain domain in runtime.AppDomains)
{
    Console.WriteLine($"Domain: {domain.Name} (ID: {domain.Id}) @ {domain.Address:x}");

    foreach (ClrModule module in domain.Modules)
        Console.WriteLine($"  Module: {module.Name}");
}
```

---

## Thread Safety

In ClrMD 2.0+, if `runtime.IsThreadSafe` returns `true`, all functions may be called from multiple threads. However, parallelism typically provides minimal performance gains because `mscordaccore.dll` takes a global lock around most operations.

---

## Checking Heap Corruption

```csharp
if (heap.IsObjectCorrupted(obj.Address, out ObjectCorruption? corruption))
{
    Console.WriteLine("Corrupted: " + corruption);
}

if (heap.FullyVerifyObject(obj.Address, out IEnumerable<ObjectCorruption> issues))
{
    // object is fully valid
}
else
{
    foreach (var issue in issues)
        Console.WriteLine("Issue: " + issue.Kind);
}
```

> `FullyVerifyObject` can return false even for non-corrupted heaps if the process was paused mid-allocation. Treat it as a warning signal, not definitive proof of corruption.
