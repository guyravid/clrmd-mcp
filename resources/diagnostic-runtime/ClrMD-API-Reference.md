# ClrMD API Reference for MCP Development

**Source:** IL disassembly of `Microsoft.Diagnostics.Runtime.dll` v3.1.525101 and `Microsoft.Diagnostics.Runtime.Utilities.dll` v3.1.525101
**Target Framework:** .NET Standard 2.0 (main), .NET 6.0 (utilities)
**Generated:** 2026-03-10

---

## Table of Contents

1. [Object Hierarchy](#object-hierarchy)
2. [DataTarget — Entry Point](#1-datatarget)
3. [CacheOptions](#2-cacheoptions)
4. [ClrInfo](#3-clrinfo)
5. [ClrRuntime](#4-clrruntime)
6. [ClrHeap](#5-clrheap)
7. [ClrSubHeap](#6-clrsubheap)
8. [ClrSegment](#7-clrsegment)
9. [ClrObject](#8-clrobject-struct)
10. [ClrType](#9-clrtype)
11. [ClrField / ClrInstanceField / ClrStaticField](#10-fields)
12. [ClrMethod](#11-clrmethod)
13. [ClrThread](#12-clrthread)
14. [ClrStackFrame / ClrStackRoot](#13-stack-frames)
15. [ClrRoot](#14-clrroot)
16. [ClrHandle](#15-clrhandle)
17. [ClrException](#16-clrexception)
18. [ClrModule](#17-clrmodule)
19. [ClrAppDomain](#18-clrappdomain)
20. [ClrThreadPool](#19-clrthreadpool)
21. [GCRoot — Path Finding](#20-gcroot)
22. [Specialized Types](#21-specialized-types)
23. [Enumerations](#22-enumerations)
24. [COM Interop Types](#23-com-interop-types)
25. [Utilities Assembly](#24-utilities-assembly)
26. [Critical Patterns & Constraints](#25-critical-patterns--constraints)

---

## Object Hierarchy

```
DataTarget (IDisposable)                         — entry point; loads dump or attaches to process
  ├── CacheOptions                               — controls internal caching behavior
  ├── DataReader: IDataReader                    — low-level memory reader
  ├── FileLocator: IFileLocator                  — symbol/DAC file resolution
  └── ClrVersions: ImmutableArray<ClrInfo>       — CLR runtimes found in target
        └── ClrInfo.CreateRuntime() → ClrRuntime

ClrRuntime (IDisposable)                         — root for all CLR inspection
  ├── Heap: ClrHeap                              — GC heap analysis
  │     ├── SubHeaps: ImmutableArray<ClrSubHeap> — per-CPU heaps (server GC)
  │     │     └── Segments: ImmutableArray<ClrSegment>
  │     │           └── EnumerateObjects() → IEnumerable<ClrObject>
  │     ├── EnumerateObjects()                   — flattened heap walk
  │     ├── EnumerateRoots()                     — GC root enumeration
  │     └── FreeType / StringType / ObjectType / ExceptionType
  ├── Threads: ImmutableArray<ClrThread>
  │     ├── EnumerateStackTrace()                — managed stack frames
  │     ├── EnumerateStackRoots()                — stack GC roots
  │     └── CurrentException                     — per-thread exception
  ├── AppDomains: ImmutableArray<ClrAppDomain>
  ├── EnumerateModules()                         — loaded managed modules
  ├── EnumerateHandles()                         — GC handle table
  └── ThreadPool: ClrThreadPool                  — threadpool diagnostics
```

---

## 1. DataTarget

**Namespace:** `Microsoft.Diagnostics.Runtime`
**IDisposable:** YES — failure to dispose leaves dump files locked on disk; live process attachments leave target suspended.

### Factory Methods

| Method | Description |
|--------|-------------|
| `LoadDump(string path)` | Load a crash dump file |
| `LoadDump(string path, CacheOptions options)` | Load with custom cache options |
| `AttachToProcess(int pid, bool suspend)` | Attach to live process. `suspend: true` recommended for consistent data |
| `CreateSnapshotAndAttach(int pid)` | Snapshot without long suspension. Windows: `PssCreateSnapshot` (fast, in-memory). Linux: temp coredump on disk (slower) |
| `DataTarget(CustomDataTarget custom)` | Constructor for custom/mock data sources |

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `DataReader` | `IDataReader` | Low-level memory reader for target |
| `CacheOptions` | `CacheOptions` | Memory caching configuration |
| `FileLocator` | `IFileLocator?` | Symbol/DAC file locator |
| `ClrVersions` | `ImmutableArray<ClrInfo>` | All CLR runtimes found in target |

### Methods

| Method | Return | Description |
|--------|--------|-------------|
| `SetSymbolPath(string path)` | `void` | Set `_NT_SYMBOL_PATH` for DAC resolution |
| `EnumerateModules()` | `IEnumerable<ModuleInfo>` | All modules (managed + native) |
| `Dispose()` | `void` | Release file lock / detach from process |

---

## 2. CacheOptions

Controls what ClrMD caches internally. Disabling caches reduces memory but slows operations.

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `CacheTypes` | `bool` | `true` | Cache type metadata |
| `CacheFields` | `bool` | `true` | Cache field metadata |
| `CacheMethods` | `bool` | `true` | Cache method metadata |
| `CacheStackTraces` | `bool` | `true` | Cache thread stack traces |
| `CacheStackRoots` | `bool` | `true` | Cache stack root enumeration |
| `CacheTypeNames` | `StringCaching` | `Intern` | Type name string caching strategy |
| `CacheFieldNames` | `StringCaching` | `Intern` | Field name string caching strategy |
| `CacheMethodNames` | `StringCaching` | `Intern` | Method name string caching strategy |
| `MaxDumpCacheSize` | `long` | varies | Max dump cache size in bytes |
| `UseOSMemoryFeatures` | `bool` | `true` | Use OS memory optimization features |

**StringCaching enum:** `None`, `Intern`, `DictLookup`

---

## 3. ClrInfo

Describes a CLR version found in the target.

| Property | Type | Description |
|----------|------|-------------|
| `Version` | `Version` | CLR version (e.g., 6.0.x) |
| `Flavor` | `ClrFlavor` | `Desktop` (.NET Framework) or `Core` (.NET Core/5+) |
| `DacInfo` | `DacInfo` | DAC binary metadata (file size, timestamp, path) |
| `LocalDacPath` | `string?` | Local DAC path if available |

| Method | Return | Description |
|--------|--------|-------------|
| `CreateRuntime()` | `ClrRuntime` | Create runtime using auto-located DAC |
| `CreateRuntime(string dacPath)` | `ClrRuntime` | Create runtime with explicit DAC path |

---

## 4. ClrRuntime

**IDisposable:** YES — releases DAC resources.

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `ClrInfo` | `ClrInfo` | Version/flavor information |
| `DataTarget` | `DataTarget` | Parent DataTarget |
| `Heap` | `ClrHeap` | GC heap accessor |
| `Threads` | `ImmutableArray<ClrThread>` | All managed threads |
| `AppDomains` | `ImmutableArray<ClrAppDomain>` | All AppDomains |
| `SystemDomain` | `ClrAppDomain?` | System AppDomain (.NET Framework only) |
| `SharedDomain` | `ClrAppDomain?` | Shared AppDomain (.NET Framework only) |
| `BaseClassLibrary` | `ClrModule?` | mscorlib / System.Runtime / System.Private.CoreLib |
| `ThreadPool` | `ClrThreadPool` | Thread pool statistics |
| `IsThreadSafe` | `bool` | Whether concurrent access is supported |

### Methods

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateModules()` | `IEnumerable<ClrModule>` | All loaded managed modules |
| `EnumerateHandles()` | `IEnumerable<ClrHandle>` | GC handle table |
| `EnumerateJitManagers()` | `IEnumerable<ClrJitManager>` | JIT compiler managers |
| `EnumerateClrNativeHeaps()` | `IEnumerable<ClrNativeHeapInfo>` | CLR native heap regions |
| `GetTypeByMethodTable(ulong mt)` | `ClrType?` | Resolve type from method table address |
| `GetTypeByHandle(ulong handle)` | `ClrType?` | Resolve type from handle |
| `GetMethodByHandle(ulong handle)` | `ClrMethod?` | Find method by handle |
| `FlushCachedData()` | `void` | Clear all caches. **Invalidates all objects** except DataTarget and ClrRuntime |
| `Dispose()` | `void` | Release runtime/DAC resources |

---

## 5. ClrHeap

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `Runtime` | `ClrRuntime` | Parent runtime |
| `CanWalkHeap` | `bool` | `false` if process was mid-GC. Partial results possible |
| `SubHeaps` | `ImmutableArray<ClrSubHeap>` | Per-CPU sub-heaps (1 for workstation GC, N for server GC) |
| `Segments` | `ImmutableArray<ClrSegment>` | All segments flattened and sorted by address |
| `FreeType` | `ClrType` | Type representing free heap space |
| `StringType` | `ClrType` | `System.String` type reference |
| `ObjectType` | `ClrType` | `System.Object` type reference |
| `ExceptionType` | `ClrType` | `System.Exception` type reference |

### Methods — Object Enumeration

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateObjects()` | `IEnumerable<ClrObject>` | All objects on the heap (flattened walk) |
| `GetObject(ulong addr)` | `ClrObject` | Create object handle from raw address |
| `GetObjectType(ulong addr)` | `ClrType?` | Get type of object at address |
| `GetTypeByMethodTable(ulong mt)` | `ClrType?` | Resolve type from method table |

### Methods — Root Enumeration

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateRoots()` | `IEnumerable<ClrRoot>` | All GC roots (stack + handle + finalizer) |
| `EnumerateFinalizerRoots()` | `IEnumerable<ClrRoot>` | Finalizer queue roots only |

### Methods — Heap Integrity

| Method | Return | Description |
|--------|--------|-------------|
| `IsObjectCorrupted(ulong addr, out ObjectCorruption? result)` | `bool` | Quick single-object corruption check |
| `FullyVerifyObject(ulong addr, out IEnumerable<ObjectCorruption> issues)` | `bool` | Deep verification of single object |
| `VerifyHeap()` | `IEnumerable<ObjectCorruption>` | Walk entire heap checking for corruption |

### Methods — Segment Lookup

| Method | Return | Description |
|--------|--------|-------------|
| `GetSegmentByAddress(ulong addr)` | `ClrSegment?` | Find segment containing address |

---

## 6. ClrSubHeap

Represents a per-CPU GC sub-heap. Server GC creates one per logical processor.

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `Heap` | `ClrHeap` | Parent heap |
| `Index` | `int` | Sub-heap index |
| `Address` | `ulong` | Sub-heap structure address |
| `Segments` | `ImmutableArray<ClrSegment>` | Segments in this sub-heap |
| `HasPinnedObjectHeap` | `bool` | Has POH segments (.NET 5+) |
| `HasRegions` | `bool` | Using region-based GC (.NET 7+) |
| `HasBackgroundGC` | `bool` | Background GC enabled |
| `Allocated` | `ulong` | Allocation pointer |
| `MarkArray` | `ulong` | Mark array address |
| `State` | `HeapMarkState` | Current mark state |
| `CurrentSweepPosition` | `ulong` | Current sweep position |
| `SavedSweepEphemeralSegment` | `ulong` | Saved sweep ephemeral segment |
| `SavedSweepEphemeralStart` | `ulong` | Saved sweep start position |
| `BackgroundSavedLowestAddress` | `ulong` | BGC low address |
| `BackgroundSavedHighestAddress` | `ulong` | BGC high address |
| `GenerationTable` | `ImmutableArray<ClrGenerationData>` | Per-generation statistics |
| `EphemeralHeapSegment` | `ulong` | Ephemeral segment address |
| `FinalizationPointers` | `ImmutableArray<ulong>` | Finalization pointer array |
| `FinalizerQueueRoots` | `MemoryRange` | Finalizer queue root range |
| `FinalizerQueueObjects` | `MemoryRange` | Finalizer queue object range |
| `GenerationalFinalizableObjects` | `ImmutableArray<MemoryRange>` | Per-gen finalizable objects |
| `AllocationContext` | `MemoryRange` | Current allocation context |
| `LowestAddress` | `ulong` | Lowest managed address |
| `HighestAddress` | `ulong` | Highest managed address |
| `CardTable` | `ulong` | Card table address |

---

## 7. ClrSegment

A contiguous region of GC heap memory.

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | Segment start address |
| `Length` | `ulong` | Segment length |
| `Kind` | `GCSegmentKind` | Generation / LOH / POH / Frozen |
| `Flags` | `ClrSegmentFlags` | Segment flags |
| `FirstObjectAddress` | `ulong` | Address of first object |
| `CommittedMemory` | `MemoryRange` | Committed virtual memory range |
| `ReservedMemory` | `MemoryRange` | Reserved virtual memory range |
| `LogicalHeap` | `int` | Sub-heap index (server GC) |
| `SubHeap` | `ClrSubHeap` | Owning sub-heap |

### Methods

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateObjects()` | `IEnumerable<ClrObject>` | Objects in this segment |
| `GetObject(ulong addr)` | `ClrObject` | Get object at address within segment |

---

## 8. ClrObject (struct)

Represents a single object on the GC heap. This is a **value type** (struct).

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | Object address in target memory |
| `Type` | `ClrType?` | Object type (null if `IsNull` or `!IsValid`) |
| `Size` | `ulong` | Object size in bytes (includes header) |
| `IsNull` | `bool` | `Address == 0` |
| `IsValid` | `bool` | Address points to a valid object |
| `IsException` | `bool` | Derives from `System.Exception` |
| `IsDelegate` | `bool` | Is a delegate type |
| `IsRuntimeType` | `bool` | Is a `System.RuntimeType` instance |
| `IsArray` | `bool` | Is an array |
| `IsFree` | `bool` | Represents free heap space |
| `ContainsPointers` | `bool` | Contains object reference fields |
| `HasThinLock` | `bool` | Has thin lock in sync block |

### Methods — Field Access

| Method | Return | Description |
|--------|--------|-------------|
| `ReadField<T>(string name)` | `T` | Read primitive/value field by name |
| `ReadObjectField(string name)` | `ClrObject` | Read object reference field |
| `ReadValueTypeField(string name)` | `ClrValueType` | Read embedded struct field |
| `ReadStringField(string name)` | `string?` | Read string field value |
| `HasField(string name)` | `bool` | Check if field exists |

### Methods — Type Conversion

| Method | Return | Description |
|--------|--------|-------------|
| `AsException()` | `ClrException` | Cast to exception (get Message, HResult, etc.) |
| `AsArray()` | `ClrArray` | Cast to array (get Length, elements) |
| `AsDelegate()` | `ClrDelegate` | Cast to delegate (get target method) |
| `AsRuntimeType()` | `ClrType` | Get the Type object this RuntimeType represents |

### Methods — Reference Walking

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateReferences(bool carefully, bool dependantHandles)` | `IEnumerable<ClrObject>` | All referenced objects. `carefully:true` validates each ref (slower). `dependantHandles:true` includes ConditionalWeakTable refs |
| `EnumerateReferencesWithFields()` | `IEnumerable<ClrReference>` | References with field name/offset info |
| `EnumerateReferenceAddresses(bool carefully, bool dependantHandles)` | `IEnumerable<ulong>` | Raw reference addresses |

---

## 9. ClrType

**Abstract class** describing a .NET type.

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `Name` | `string?` | Full type name (e.g., `System.Collections.Generic.List<System.String>`) |
| `Module` | `ClrModule` | Defining module |
| `MethodTable` | `ulong` | Method table address |
| `BaseType` | `ClrType?` | Parent type |
| `ComponentType` | `ClrType?` | Array element type |
| `ElementType` | `ClrElementType` | Primitive/element classification |
| `BaseSize` | `uint` | Minimum object size |
| `ComponentSize` | `uint` | Array element size (0 for non-arrays) |
| `StaticSize` | `uint` | Size of static data |
| `MetadataToken` | `int` | Metadata token |
| `ContainsPointers` | `bool` | Contains object reference fields |
| `IsAbstract` | `bool` | |
| `IsArray` | `bool` | |
| `IsDelegate` | `bool` | |
| `IsEnum` | `bool` | |
| `IsException` | `bool` | Derives from `System.Exception` |
| `IsFinalizable` | `bool` | Has a finalizer |
| `IsFree` | `bool` | Free heap space marker |
| `IsInterface` | `bool` | |
| `IsObjectReference` | `bool` | |
| `IsPrimitive` | `bool` | |
| `IsPublic` | `bool` | |
| `IsSealed` | `bool` | |
| `IsString` | `bool` | Is `System.String` |
| `IsValueType` | `bool` | Is struct/enum |
| `IsShared` | `bool` | Shared across AppDomains |

### Methods — Field Enumeration

| Method | Return | Description |
|--------|--------|-------------|
| `Fields` | `ImmutableArray<ClrInstanceField>` | Instance fields (property) |
| `StaticFields` | `ImmutableArray<ClrStaticField>` | Static fields (property) |
| `ThreadStaticFields` | `ImmutableArray<ClrThreadStaticField>` | Thread-static fields (property) |
| `Methods` | `ImmutableArray<ClrMethod>` | Methods (property) |
| `GetFieldByName(string name)` | `ClrInstanceField?` | Find instance field by name |
| `GetStaticFieldByName(string name)` | `ClrStaticField?` | Find static field by name |

### Methods — Type Navigation

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateInterfaces()` | `IEnumerable<ClrInterface>` | Implemented interfaces |
| `EnumerateGenericParameters()` | `IEnumerable<ClrGenericParameter>` | Generic type parameters |
| `GetSize(ulong objAddr)` | `ulong` | Object instance size at address |
| `IsAssignableTo(ClrType other)` | `bool` | Type compatibility check |

---

## 10. Fields

### ClrField (abstract base)

| Property | Type | Description |
|----------|------|-------------|
| `Name` | `string?` | Field name |
| `Type` | `ClrType?` | Field type |
| `Offset` | `int` | Field offset in object |
| `Size` | `int` | Field size |
| `ElementType` | `ClrElementType` | Primitive/element classification |
| `IsObjectReference` | `bool` | Points to managed object |
| `IsValueType` | `bool` | Embedded value type |
| `IsPrimitive` | `bool` | Primitive type |
| `Token` | `int` | Metadata token |

### ClrInstanceField : ClrField

Represents an instance field on an object.

| Method | Return | Description |
|--------|--------|-------------|
| `Read<T>(ulong objAddr, bool interior)` | `T` | Read field value from object |
| `ReadObject(ulong objAddr, bool interior)` | `ClrObject` | Read reference field |
| `ReadString(ulong objAddr, bool interior)` | `string?` | Read string field |
| `ReadStruct(ulong objAddr, bool interior)` | `ClrValueType` | Read struct field |

### ClrStaticField : ClrField

Represents a static field.

| Method | Return | Description |
|--------|--------|-------------|
| `Read<T>(ClrAppDomain domain)` | `T` | Read static field value in AppDomain |
| `ReadObject(ClrAppDomain domain)` | `ClrObject` | Read static reference field |
| `ReadString(ClrAppDomain domain)` | `string?` | Read static string field |
| `ReadStruct(ClrAppDomain domain)` | `ClrValueType` | Read static struct field |
| `IsInitialized(ClrAppDomain domain)` | `bool` | Whether static field is initialized |

### ClrThreadStaticField : ClrField

Same as `ClrStaticField` but per-thread. Read methods take both `ClrAppDomain` and `ClrThread`.

---

## 11. ClrMethod

| Property | Type | Description |
|----------|------|-------------|
| `Name` | `string?` | Method name |
| `Signature` | `string?` | Full method signature |
| `MethodTable` | `ulong` | Parent type method table |
| `MethodDesc` | `ulong` | Method descriptor address |
| `NativeCode` | `ulong` | JIT-compiled native code address |
| `CompilationType` | `MethodCompilationType` | `Jit`, `Ngen`, `ReadyToRun`, or `None` |
| `MetadataToken` | `int` | Metadata token |
| `IsPublic` | `bool` | |
| `IsPrivate` | `bool` | |
| `IsInternal` | `bool` | |
| `IsProtected` | `bool` | |
| `IsAbstract` | `bool` | |
| `IsVirtual` | `bool` | |
| `IsStatic` | `bool` | |
| `IsFinal` | `bool` | |
| `IsPInvoke` | `bool` | |
| `IsSpecialName` | `bool` | |
| `IsRTSpecialName` | `bool` | |

### Methods

| Method | Return | Description |
|--------|--------|-------------|
| `GetILInfo()` | `ILInfo?` | IL code information |
| `EnumerateILToNativeMap()` | `IEnumerable<ILToNativeMap>` | IL-to-native offset mapping |
| `GetHotColdRegions()` | `HotColdRegions` | Hot/cold code regions |

---

## 12. ClrThread

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | Thread structure address |
| `OSThreadId` | `uint` | OS thread ID |
| `ManagedThreadId` | `int` | .NET managed thread ID |
| `CurrentAppDomain` | `ClrAppDomain?` | AppDomain of topmost frame |
| `CurrentException` | `ClrException?` | Last thrown exception on thread |
| `LockCount` | `uint` | Number of monitors held |
| `State` | `ClrThreadState` | Thread state flags |
| `StackBase` | `ulong` | Stack base address |
| `StackLimit` | `ulong` | Stack limit address |
| `IsAlive` | `bool` | |
| `IsBackground` | `bool` | Background thread |
| `IsFinalizer` | `bool` | Finalizer thread |
| `IsGC` | `bool` | GC thread |
| `IsSuspendingEE` | `bool` | Suspending execution engine |
| `IsThreadpoolWorker` | `bool` | |
| `IsThreadpoolCompletionPort` | `bool` | IOCP thread |
| `IsThreadpoolTimer` | `bool` | Timer thread |
| `IsThreadpoolGate` | `bool` | Gate thread |
| `IsAborted` | `bool` | |
| `IsAbortRequested` | `bool` | |
| `IsUnstarted` | `bool` | |
| `IsUserSuspended` | `bool` | |
| `IsDebugSuspended` | `bool` | |
| `IsCoInitialized` | `bool` | COM initialized |
| `IsSTA` | `bool` | STA apartment |
| `IsMTA` | `bool` | MTA apartment |

### Methods

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateStackTrace()` | `IEnumerable<ClrStackFrame>` | Managed stack frames. **WARNING: can infinite-loop on corrupted stacks** |
| `EnumerateStackTrace(bool includeContext)` | `IEnumerable<ClrStackFrame>` | With optional CONTEXT records |
| `EnumerateStackRoots()` | `IEnumerable<ClrStackRoot>` | Stack-based GC roots |

---

## 13. Stack Frames

### ClrStackFrame

| Property | Type | Description |
|----------|------|-------------|
| `InstructionPointer` | `ulong` | RIP/EIP — current instruction |
| `StackPointer` | `ulong` | RSP/ESP — stack pointer |
| `Method` | `ClrMethod?` | Method being executed (null for native/runtime frames) |
| `Kind` | `ClrStackFrameKind` | `ManagedMethod`, `Runtime`, or `Unknown` |
| `FrameName` | `string?` | Display name for runtime/native frames |
| `Thread` | `ClrThread` | Owning thread |

### ClrStackRoot : ClrRoot

Stack-based GC root with stack frame context.

| Property | Type | Description |
|----------|------|-------------|
| `StackFrame` | `ClrStackFrame` | Stack frame containing this root |
| `RegisterName` | `string?` | CPU register name (if register root) |
| `RegisterOffset` | `int` | Offset from register |

---

## 14. ClrRoot

A GC root — keeps a managed object alive.

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | Root location in memory |
| `Object` | `ClrObject` | The rooted object |
| `ObjectAddress` | `ulong` | Address of rooted object |
| `RootKind` | `ClrRootKind` | Kind of root |
| `IsInterior` | `bool` | Points into interior of object |
| `IsPinned` | `bool` | Pinned root (prevents GC move) |

---

## 15. ClrHandle

A GC handle — reference from unmanaged to managed.

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | Handle address |
| `Object` | `ClrObject` | Referenced object |
| `HandleKind` | `ClrHandleKind` | Handle type |
| `ReferenceCount` | `uint` | COM ref count (RefCounted handles only) |
| `DependentTarget` | `ClrObject` | Target for dependent handles |
| `DependentType` | `ClrType?` | Type of dependent target |
| `AppDomain` | `ClrAppDomain?` | Owning AppDomain |
| `IsPinned` | `bool` | Whether handle is pinning |
| `IsStrong` | `bool` | Whether handle is strong (prevents collection) |

---

## 16. ClrException

| Property | Type | Description |
|----------|------|-------------|
| `Type` | `ClrType` | Exception type |
| `Message` | `string?` | Exception message |
| `Address` | `ulong` | Exception object address |
| `HResult` | `int` | HRESULT code |
| `Inner` | `ClrException?` | Inner exception (chain) |
| `Thread` | `ClrThread?` | Thread that threw the exception |

### Methods

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateStackTrace()` | `ImmutableArray<ClrStackFrame>` | Exception stack trace frames |

---

## 17. ClrModule

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | Module structure address |
| `Name` | `string?` | Module file name/path |
| `AssemblyName` | `string?` | Assembly display name |
| `AssemblyAddress` | `ulong` | Assembly structure address |
| `ImageBase` | `ulong` | PE image base address |
| `Size` | `ulong` | Module image size |
| `MetadataAddress` | `ulong` | Metadata start address |
| `MetadataLength` | `ulong` | Metadata size |
| `IsDynamic` | `bool` | Dynamic module (Reflection.Emit) |
| `IsPEFile` | `bool` | Backed by PE file on disk |
| `Layout` | `ModuleLayout` | Memory layout |
| `Pdb` | `PdbInfo?` | PDB information |

### Methods

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateTypeDefToMethodTableMap()` | `IEnumerable<(ulong, int)>` | TypeDef token to MethodTable mapping |
| `GetTypeByName(string name)` | `ClrType?` | Find type by fully-qualified name |
| `ResolveToken(int token)` | `ClrType?` / `ClrMethod?` | Resolve metadata token |

---

## 18. ClrAppDomain

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | AppDomain structure address |
| `Name` | `string?` | AppDomain name |
| `Id` | `int` | AppDomain ID |
| `Modules` | `ImmutableArray<ClrModule>` | Loaded modules |
| `ConfigurationFile` | `string?` | Config file path |
| `ApplicationBase` | `string?` | Application base directory |

---

## 19. ClrThreadPool

Comprehensive thread pool diagnostics.

### Properties

| Property | Type | Description |
|----------|------|-------------|
| `UsingPortableThreadPool` | `bool` | Using .NET portable thread pool |
| `UsingWindowsThreadPool` | `bool` | Using Windows native thread pool |
| `CpuUtilization` | `int` | CPU utilization percentage |
| `MinThreads` | `int` | Minimum worker threads |
| `MaxThreads` | `int` | Maximum worker threads |
| `IdleWorkerThreads` | `int` | Idle worker thread count |
| `ActiveWorkerThreads` | `int` | Active worker thread count |
| `RetiredWorkerThreads` | `int` | Retired worker thread count |
| `WindowsThreadPoolThreadCount` | `int` | Windows TP thread count |
| `TotalCompletionPorts` | `int` | Total IOCP threads |
| `FreeCompletionPorts` | `int` | Free IOCP threads |
| `MaxFreeCompletionPorts` | `int` | Max free IOCP threads |
| `CompletionPortCurrentLimit` | `int` | IOCP current limit |
| `MinCompletionPorts` | `int` | Min IOCP threads |
| `MaxCompletionPorts` | `int` | Max IOCP threads |
| `HasLegacyData` | `bool` | Whether legacy TP data is available |

### Methods

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateHillClimbingLog()` | `IEnumerable<HillClimbingLogEntry>` | Hill climbing algorithm log |
| `EnumerateLegacyWorkRequests()` | `IEnumerable<LegacyThreadPoolWorkRequest>` | Legacy work request queue |

---

## 20. GCRoot

Utility for finding GC root paths to a specific object. Answers "why is this object alive?"

### Constructor

```csharp
GCRoot(ClrHeap heap, ClrObject target)
```

### Methods

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateRootPaths()` | `IEnumerable<(ClrRoot Root, ChainLink Path)>` | All root paths to target |
| `EnumerateRootPaths(CancellationToken)` | `IEnumerable<(ClrRoot, ChainLink)>` | With cancellation support |
| `FindPathFrom(ClrObject start)` | `ChainLink?` | Find path from specific object to target |
| `FindPathFrom(ClrObject start, CancellationToken)` | `ChainLink?` | With cancellation support |

### ChainLink (nested class)

Represents a link in a reference chain from root to target.

| Property | Type | Description |
|----------|------|-------------|
| `Object` | `ClrObject` | Object at this link |
| `Next` | `ChainLink?` | Next link toward target |

---

## 21. Specialized Types

### ClrArray (struct)

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | Array address |
| `Type` | `ClrType` | Array type |
| `Length` | `int` | Array length (1D) |
| `Rank` | `int` | Array rank |
| `IsMultiDimensional` | `bool` | Multi-dimensional array |

| Method | Return | Description |
|--------|--------|-------------|
| `GetObjectValue(int index)` | `ClrObject` | Get element as object reference |
| `GetValue<T>(int index)` | `T` | Get element as primitive/struct |
| `GetLength(int dimension)` | `int` | Length of specific dimension |
| `GetLowerBound(int dimension)` | `int` | Lower bound of dimension |

### ClrDelegate (struct)

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | Delegate address |
| `Type` | `ClrType` | Delegate type |
| `HasMultipleTargets` | `bool` | Is a multicast delegate |

| Method | Return | Description |
|--------|--------|-------------|
| `EnumerateDelegateTargets()` | `IEnumerable<ClrDelegateTarget>` | All delegate targets (multicast) |
| `GetDelegateTarget()` | `ClrDelegateTarget?` | Single delegate target |

### ClrDelegateTarget

| Property | Type | Description |
|----------|------|-------------|
| `Method` | `ClrMethod?` | Target method |
| `MethodAddress` | `ulong` | Method pointer |
| `TargetObject` | `ClrObject` | `this` object (if instance method) |

### ClrValueType (struct)

Embedded value type (struct) within a heap object.

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | Address within parent object |
| `Type` | `ClrType?` | Struct type |

| Method | Return | Description |
|--------|--------|-------------|
| `ReadField<T>(string name)` | `T` | Read field by name |
| `ReadObjectField(string name)` | `ClrObject` | Read reference field |
| `ReadStringField(string name)` | `string?` | Read string field |
| `ReadValueTypeField(string name)` | `ClrValueType` | Read nested struct field |

### ClrEnum

| Method | Return | Description |
|--------|--------|-------------|
| `GetEnumName(ClrType type, object value)` | `string?` | Get enum constant name |
| `EnumerateNames(ClrType type)` | `IEnumerable<string>` | All enum names |
| `EnumerateValues(ClrType type)` | `IEnumerable<(string, object)>` | All name-value pairs |
| `GetEnumElementType(ClrType type)` | `ClrElementType` | Underlying type |

### ClrReference (struct)

| Property | Type | Description |
|----------|------|-------------|
| `Object` | `ClrObject` | Referenced object |
| `Offset` | `int` | Offset within source object |
| `Field` | `ClrInstanceField?` | Field that holds this reference |
| `IsArrayElement` | `bool` | Reference is an array element |
| `IsDependentHandle` | `bool` | From ConditionalWeakTable |

### ClrGenerationData

| Property | Type | Description |
|----------|------|-------------|
| `StartSegment` | `ulong` | First segment |
| `AllocationStart` | `ulong` | Allocation start |
| `AllocationContextPointer` | `ulong` | Allocation context |
| `AllocationContextLimit` | `ulong` | Allocation limit |

### ObjectCorruption

| Property | Type | Description |
|----------|------|-------------|
| `Object` | `ClrObject` | The corrupted object |
| `Offset` | `int` | Offset where corruption detected |
| `Kind` | `ObjectCorruptionKind` | Type of corruption |
| `SyncBlockIndex` | `int` | Sync block index |
| `ClrSyncBlockIndex` | `int` | CLR sync block index |

### SyncBlock

| Property | Type | Description |
|----------|------|-------------|
| `Object` | `ulong` | Object address |
| `Index` | `int` | Sync block index |
| `ComFlags` | `SyncBlockComFlags` | COM interop flags |
| `IsComCallWrapper` | `bool` | Has CCW |
| `IsRuntimeCallableWrapper` | `bool` | Has RCW |
| `IsComClassFactory` | `bool` | Is class factory |
| `MonitorHeldCount` | `int` | Monitor held count |
| `Recursion` | `int` | Monitor recursion count |
| `HoldingThread` | `ulong` | Thread holding monitor |
| `AdditionalThreadCount` | `int` | Waiting thread count |

### MemoryRange (struct)

| Property | Type | Description |
|----------|------|-------------|
| `Start` | `ulong` | Start address |
| `End` | `ulong` | End address |
| `Length` | `ulong` | Length in bytes |

### ClrOutOfMemoryInfo

| Property | Type | Description |
|----------|------|-------------|
| `Reason` | `OutOfMemoryReason` | OOM reason |
| `GetMemoryFailure` | `GetMemoryFailureReason` | Memory failure reason |
| `IsLargeObjectHeap` | `bool` | LOH allocation failure |
| `AllocSize` | `ulong` | Attempted allocation size |
| `AvailablePageFileMB` | `ulong` | Available page file |
| `GCIndex` | `ulong` | GC index at time of failure |

### HillClimbingLogEntry

| Property | Type | Description |
|----------|------|-------------|
| `TickCount` | `int` | Time of entry |
| `Transition` | `HillClimbingTransition` | Transition type |
| `NewThreadCount` | `int` | New thread count after transition |
| `SampleDuration` | `float` | Sample duration |

### ClrNativeHeapInfo

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | Heap address |
| `Kind` | `NativeHeapKind` | Heap kind |
| `State` | `ClrNativeHeapState` | Heap state |
| `MemoryRange` | `MemoryRange` | Address range |

### ClrJitManager

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | JIT manager address |
| `Kind` | `CodeHeapKind` | Code heap kind |

### PdbInfo

| Property | Type | Description |
|----------|------|-------------|
| `Guid` | `Guid` | PDB GUID |
| `Revision` | `int` | PDB revision |
| `Path` | `string?` | PDB file path |

### ModuleInfo (abstract)

| Property | Type | Description |
|----------|------|-------------|
| `ImageBase` | `ulong` | Image base |
| `FileSize` | `uint` | File size |
| `TimeStamp` | `uint` | Time stamp |
| `FileName` | `string?` | File name |
| `Kind` | `ModuleKind` | Module kind |

### ClrThinLock

| Property | Type | Description |
|----------|------|-------------|
| `Thread` | `ClrThread?` | Thread holding thin lock |
| `Recursion` | `int` | Recursion count |

### ClrSyncBlockCleanupData / ClrRcwCleanupData

Internal CLR cleanup tracking for COM interop resources.

---

## 22. Enumerations

### GCSegmentKind

```
Generation0, Generation1, Generation2, Large, Pinned, Frozen, Ephemeral
```

### ClrRootKind

```
None, StaticVar, ThreadStaticVar, LocalVar, Strong, Weak, Pinning,
AsyncPinning, FinalizerQueue, ClrHandle
```

### ClrHandleKind

```
WeakShort, WeakLong, Strong, Pinned, Variable, RefCounted,
Dependent, AsyncPinned, SizedRef
```

### ClrElementType

```
Unknown, Void, Boolean, Char, SByte, Byte, Int16, UInt16,
Int32, UInt32, Int64, UInt64, Single, Double, String,
Pointer, ByRef, ValueType, Class, Array, SZArray, Object,
IntPtr, UIntPtr, FunctionPointer, NativeInt, NativeUInt
```

### ClrStackFrameKind

```
Unknown, ManagedMethod, Runtime
```

### MethodCompilationType

```
None, Jit, Ngen, ReadyToRun
```

### ClrFlavor

```
Desktop    — .NET Framework (4.5+)
Core       — .NET Core / .NET 5+
```

### ClrThreadState (flags)

Thread state bit flags including: `Background`, `Unstarted`, `Aborted`, `AbortRequested`,
`SuspendRequested`, `STA`, `MTA`, `CoInitialized`, `Finalizer`, `GC`, etc.

### ObjectCorruptionKind

```
None, InvalidMethodTable, InvalidThinlock, SyncBlockMismatch,
SyncBlockZero, ObjectTooLarge, InvalidMemberObj, InvalidFreeObjectSize, ...
```

### GCMode

```
Cooperative, Preemptive
```

### Generation

```
Generation0, Generation1, Generation2, Large, Pinned, Frozen
```

### OutOfMemoryReason

```
None, Budget, CantCommit, CantReserve, LOH, LowMem, UnproductiveFullGC
```

### GetMemoryFailureReason

```
None, Succeeded, NoFailure, BudgetTooSmall, CantGrow
```

### HillClimbingTransition

```
Warmup, Initializing, RandomMove, ClimbingMove, ChangePoint,
Stabilizing, Starvation, ThreadTimedOut, CooperativeBlocking, Undefined
```

### NativeHeapKind

```
Unknown, LoaderCodeHeap, HostCodeHeap, StubHeap, HighFrequencyHeap,
LowFrequencyHeap, IndirectionCellHeap, LookupHeap, ResolveHeap,
DispatchHeap, CacheEntryHeap, VtableHeap, StubPrecodeHeap,
FixupPrecodeHeap, NewStubPrecodeHeap, ExecutionManager, JitHostCodeHeap
```

### CodeHeapKind

```
None, Loader, Host, Unknown
```

### StringCaching

```
None, Intern, DictLookup
```

### SyncBlockComFlags (flags)

```
None, ComCallableWrapper, RuntimeCallableWrapper, ComClassFactory
```

### ClrSegmentFlags (flags)

```
None, ReadOnly
```

---

## 23. COM Interop Types

### ComCallableWrapper (CCW)

.NET object exposed to COM.

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | CCW address |
| `IUnknown` | `ulong` | IUnknown pointer |
| `Object` | `ulong` | Managed object address |
| `Handle` | `ulong` | GC handle |
| `RefCount` | `int` | COM reference count |
| `Interfaces` | `ImmutableArray<ComInterfaceData>` | Exposed COM interfaces |

### RuntimeCallableWrapper (RCW)

COM object wrapped for .NET consumption.

| Property | Type | Description |
|----------|------|-------------|
| `Address` | `ulong` | RCW address |
| `IUnknown` | `ulong` | IUnknown pointer |
| `VTablePointer` | `ulong` | VTable pointer |
| `Object` | `ulong` | Managed wrapper object address |
| `RefCount` | `int` | Reference count |
| `CreatorThread` | `ulong` | Thread that created the RCW |
| `IsDisconnected` | `bool` | Disconnected from COM object |
| `Interfaces` | `ImmutableArray<ComInterfaceData>` | COM interfaces |

### ComInterfaceData (struct)

| Property | Type | Description |
|----------|------|-------------|
| `Type` | `ClrType?` | .NET interface type |
| `InterfacePointer` | `ulong` | COM interface pointer |

---

## 24. Utilities Assembly

**Assembly:** `Microsoft.Diagnostics.Runtime.Utilities.dll` v3.1
**Target:** .NET 6.0
**Depends on:** `dbgeng.dll` (Windows Debugger Engine)

### Purpose

Windows-specific DbgEng integration. Provides a bridge between ClrMD and the Windows Debugger Engine (WinDbg). **Not required for standalone dump analysis** — `DataTarget.LoadDump()` in the main assembly handles dumps directly.

### When to use

Only needed if:
- Building WinDbg extension commands (`DbgEngCommand`)
- Need to execute WinDbg commands programmatically (`IDebugControl.Execute`)
- Loading dumps via DbgEng rather than ClrMD's built-in loader
- Need low-level DbgEng memory/symbol access

### Key Public Types

#### DbgEngCommand (base class for WinDbg extensions)

- Implements `IDisposable`
- Protected properties: `DebugClient`, `DebugControl`, `DebugAdvanced`, `DebugSystemObjects`, `DebugDataSpaces`, `DebugSymbols`, `DataTarget`, `Runtimes`, `RuntimeLoadErrors`
- `RunCommandWithOutput(string cmd)` — execute WinDbg command and capture output

#### DbgEngIDataReader

- Implements `IDataReader`, `IMemoryReader`, `IDisposable`, `IThreadReader`
- Public properties: `DebugClient`, `DebugControl`, `DebugDataSpaces`, `DebugAdvanced`, `DebugSymbols`, `DebugSystemObjects`, `DisplayName`
- `CreateDataTarget(IntPtr pDebugClient)` — static factory

#### DbgEngOutputHolder

- Captures DbgEng output text
- `OutputReceived` action — callback for output
- `InterestMask` — filter output types

#### ClrRuntimeInitFailure

- `Clr: ClrInfo` — runtime that failed
- `Exception: Exception` — failure reason

### DbgEng Enums

All in `Microsoft.Diagnostics.Runtime.Utilities.DbgEng` namespace:

`DEBUG_ATTACH`, `DEBUG_CDS`, `DEBUG_CES`, `DEBUG_CREATE_PROCESS`, `DEBUG_CSS`, `DEBUG_DUMP`, `DEBUG_ECREATE_PROCESS`, `DEBUG_END`, `DEBUG_ENGOPT`, `DEBUG_EVENT`, `DEBUG_EXECUTE`, `DEBUG_FORMAT`, `DEBUG_MODNAME`, `DEBUG_MODULE`, `DEBUG_OUTCB`, `DEBUG_OUTCBI`, `DEBUG_OUTCTL`, `DEBUG_OUTPUT`, `DEBUG_SESSION`, `DEBUG_STATUS`, `DEBUG_SYMTYPE`

### DbgEng Structs

`DEBUG_CREATE_PROCESS_OPTIONS`, `DEBUG_LAST_EVENT_INFO_EXCEPTION`, `DEBUG_MODULE_PARAMETERS`, `DEBUG_READ_USER_MINIDUMP_STREAM`, `DEBUG_STACK_FRAME_EX`, `EXCEPTION_RECORD64`

### Verdict for MCP

**Not needed.** The MCP should depend only on `Microsoft.Diagnostics.Runtime` for dump analysis. The Utilities assembly adds Windows-specific DbgEng coupling and is only relevant for WinDbg plugin scenarios.

---

## 25. Critical Patterns & Constraints

### Disposal Chain

```
DataTarget.Dispose()  → releases dump file lock on disk
ClrRuntime.Dispose()  → releases DAC resources
```

Both MUST be disposed. Failure to dispose `DataTarget` leaves dump files **permanently locked** on disk until the process exits.

### Architecture Constraint

ClrMD loads the native DAC DLL (`mscordacwks.dll` / `mscordaccore.dll`). The MCP host process architecture **must match** the dump architecture:
- x86 dump → x86 host process
- x64 dump → x64 host process
- ARM64 dump → ARM64 host process

### Thread Safety

`mscordaccore.dll` acquires a **global lock** around most operations. Parallelism provides minimal benefit. Keep operations sequential per dump.

### Heap Walkability

Always check `heap.CanWalkHeap` before walking. Returns `false` if the process was mid-GC when the dump was taken. Partial/corrupted results are possible.

### Stack Trace Corruption Guard

`EnumerateStackTrace()` can **infinite-loop** on corrupted stacks. Must guard with:
- Maximum iteration count
- Progress check on `StackPointer` (must advance each frame)

### Cache Management

- `CacheOptions` controls what is cached (types, fields, methods, stack traces)
- `FlushCachedData()` clears all caches to reclaim memory
- After flush, **all previously obtained objects are invalid** (except `DataTarget` and `ClrRuntime`)
- Must re-query everything after flush

### Snapshot Behavior (Live Process)

- **Windows:** `PssCreateSnapshot` — fast, in-memory snapshot
- **Linux:** Creates temporary coredump file on disk, deleted on `Dispose()`
- `CreateSnapshotAndAttach` on Linux may **leave child process running** in some edge cases (known issue #1227)

### Nullable Reference Types

ClrMD fully implements nullable reference types. Many properties can return `null`:
- `ClrObject.Type` — null if invalid or null object
- `ClrThread.CurrentException` — null if no exception
- `ClrMethod.Name` — null for some runtime-generated methods
- `ClrModule.Name` — null for dynamic modules

Always null-check before use.

### Large Heap Considerations

A production dump can contain **millions of objects**. Full heap enumeration can:
- Take significant time (minutes for multi-GB dumps)
- Consume substantial memory if caching is enabled
- Produce millions of results that need pagination/sampling

### Objects Are Immutable Snapshots

All data represents a point-in-time snapshot. Objects cannot be modified. `FlushCachedData()` forces re-read from dump but data in the dump is static.
