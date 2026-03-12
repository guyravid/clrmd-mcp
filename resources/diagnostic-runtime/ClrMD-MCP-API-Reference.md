# ClrMD API Reference for MCP Implementation

**Assembly:** `Microsoft.Diagnostics.Runtime` v3.1.525101
**Target:** .NET Standard 2.0
**Namespace:** `Microsoft.Diagnostics.Runtime`

This reference covers the public API surface relevant to the MCP tools defined in `plans/clrmd-mcp-plan.md`. Organized by MCP tool category for easy lookup during implementation.

---

## 1. Entry Points (Dump Management Tools)

### DataTarget

Entry point for loading dumps. Implements `IDisposable` — **must** be disposed to release file locks.

```csharp
public sealed class DataTarget : IDisposable
{
    // Factory methods
    public static DataTarget LoadDump(string filePath);
    public static DataTarget LoadDump(string filePath, CacheOptions cacheOptions);
    public static DataTarget LoadDump(string displayName, Stream stream, CacheOptions? cacheOptions = null, bool leaveOpen = false);
    public static DataTarget AttachToProcess(int processId, bool suspend);
    public static DataTarget CreateSnapshotAndAttach(int processId);
    public static DataTarget CreateFromDbgEng(nint pDebugClient);

    // Constructor (for custom data readers)
    public DataTarget(CustomDataTarget customTarget);

    // Properties
    public IDataReader DataReader { get; }
    public CacheOptions CacheOptions { get; }
    public IFileLocator FileLocator { get; set; }
    public ImmutableArray<ClrInfo> ClrVersions { get; }

    // Methods
    public static void AddClrInfoProvider(IClrInfoProvider clrInfoProvider);
    public void SetSymbolPath(string symbolPath);
    public IEnumerable<ModuleInfo> EnumerateModules();
    public void Dispose();
}
```

### ClrInfo

Represents a CLR version found in the target. Factory for `ClrRuntime`.

```csharp
public sealed class ClrInfo
{
    // Properties
    public DataTarget DataTarget { get; }
    public Version Version { get; }
    public ClrFlavor Flavor { get; set; }
    public bool IsSingleFile { get; set; }
    public ImmutableArray<DebugLibraryInfo> DebuggingLibraries { get; set; }
    public ModuleInfo ModuleInfo { get; }
    public int IndexTimeStamp { get; set; }
    public int IndexFileSize { get; set; }
    public ImmutableArray<byte> BuildId { get; set; }

    // Methods
    public ClrRuntime CreateRuntime();
    public ClrRuntime CreateRuntime(string dacPath);
    public ClrRuntime CreateRuntime(string dacPath, bool ignoreMismatch);
    public override string ToString();
}
```

### CacheOptions

Controls what ClrMD caches in memory. Set on `DataTarget.CacheOptions` before calling `CreateRuntime()`.

```csharp
public sealed class CacheOptions
{
    public bool CacheTypes { get; set; }           // default: true
    public bool CacheFields { get; set; }          // default: true
    public bool CacheMethods { get; set; }         // default: true
    public bool CacheStackTraces { get; set; }     // default: true
    public bool CacheStackRoots { get; set; }      // default: true
    public StringCaching CacheTypeNames { get; set; }
    public StringCaching CacheFieldNames { get; set; }
    public StringCaching CacheMethodNames { get; set; }
    public long MaxDumpCacheSize { get; set; }
    public bool UseOSMemoryFeatures { get; set; }
}
```

---

## 2. Core Runtime (Heap Overview Tools)

### ClrRuntime

Root object for CLR inspection. Implements `IDisposable`.

```csharp
public sealed class ClrRuntime : IDisposable
{
    // Properties
    public ClrHeap Heap { get; }
    public ImmutableArray<ClrThread> Threads { get; }
    public ImmutableArray<ClrAppDomain> AppDomains { get; }
    public ClrAppDomain? SystemDomain { get; }
    public ClrAppDomain? SharedDomain { get; }
    public ClrModule? BaseClassLibrary { get; }
    public ClrThreadPool? ThreadPool { get; }
    public ClrInfo ClrInfo { get; }
    public DataTarget DataTarget { get; }
    public bool IsThreadSafe { get; }
    public bool CanFlushData { get; }

    // Methods
    public void FlushCachedData();
    public IEnumerable<ClrHandle> EnumerateHandles();
    public IEnumerable<ModuleInfo> EnumerateModules();
    public IEnumerable<ClrNativeHeapInfo> EnumerateClrNativeHeaps();
    public IEnumerable<ClrSyncBlockCleanupData> EnumerateSyncBlockCleanupData();
    public IEnumerable<ClrRcwCleanupData> EnumerateRcwCleanupData();
    public IEnumerable<ClrJitManager> EnumerateJitManagers();
    public ComCallableWrapper? CreateCCWForObject(ulong obj);
    public RuntimeCallableWrapper? CreateRCWForObject(ulong obj);
    public ClrMethod? GetMethodByHandle(ulong methodHandle);
    public ClrMethod? GetMethodByInstructionPointer(ulong ip);
    public ClrType? GetTypeByMethodTable(ulong methodTable);
    public string? GetJitHelperFunctionName(ulong ip);
    public void Dispose();
}
```

### ClrHeap

GC heap — central type for heap analysis.

```csharp
public sealed class ClrHeap
{
    // Properties
    public bool CanWalkHeap { get; }
    public bool IsServer { get; }
    public ImmutableArray<ClrSubHeap> SubHeaps { get; }
    public ImmutableArray<ClrSegment> Segments { get; }  // sorted by address across all sub-heaps
    public ClrType FreeType { get; }
    public ClrType StringType { get; }
    public ClrType ObjectType { get; }
    public ClrType ExceptionType { get; }
    public ClrRuntime Runtime { get; }

    // Object access
    public ClrObject GetObject(ulong address);
    public ClrObject GetObject(ulong address, ClrType? type);
    public ClrType? GetObjectType(ulong address);
    public ulong GetObjectSize(ulong address, ClrType type);

    // Enumeration
    public IEnumerable<ClrObject> EnumerateObjects();
    public IEnumerable<ClrObject> EnumerateObjects(ClrSegment segment);
    public IEnumerable<ClrObject> EnumerateObjects(MemoryRange range);
    public IEnumerable<ClrRoot> EnumerateRoots();
    public IEnumerable<ClrObject> EnumerateFinalizableObjects();
    public IEnumerable<ClrRoot> EnumerateFinalizerRoots();
    public IEnumerable<SyncBlock> EnumerateSyncBlocks();
    public IEnumerable<MemoryRange> EnumerateAllocationContexts();

    // Object references
    public IEnumerable<ClrObject> EnumerateObjectReferences(ulong address, ClrType type, bool carefully, bool considerDependantHandles);
    public IEnumerable<ClrReference> EnumerateReferencesWithFields(ulong address, ClrType type, bool carefully, bool considerDependantHandles);
    public IEnumerable<ulong> EnumerateReferenceAddresses(ulong address, ClrType type, bool carefully, bool considerDependantHandles);

    // Integrity verification
    public bool IsObjectCorrupted(ulong address);  // overloads exist with out params
    public bool FullyVerifyObject(ulong address);   // overloads exist with out params
    public IEnumerable<ObjectCorruption> VerifyHeap();

    // Navigation
    public ClrSegment? GetSegmentByAddress(ulong address);
    public ClrObject FindNextValidObject(ulong address);
    public ClrObject FindNextObjectOnSegment(ulong address);
    public ClrObject FindPreviousObjectOnSegment(ulong address);

    // Type lookup
    public ClrType? GetTypeByMethodTable(ulong methodTable);
    public ClrType? GetTypeByName(string typeName);
    public IEnumerable<ClrType> GetTypeByName(string moduleName, string typeName);

    // Sync block / thin lock
    public SyncBlock? GetSyncBlock(ulong obj);
    public ClrThinLock? GetThinlock(ulong obj);
    public SyncBlockComFlags GetComFlags(ulong obj);

    // Strings
    public string? ReadString(ulong address, int maxLength);

    // Exception
    public ClrException? GetExceptionObject(ulong address);
}
```

### ClrSubHeap

Per-CPU heap for Server GC (new in v3.0). Workstation GC has a single sub-heap.

```csharp
public sealed class ClrSubHeap
{
    // Properties
    public ClrHeap Heap { get; }
    public int Index { get; }
    public ulong Address { get; }
    public ImmutableArray<ClrSegment> Segments { get; }
    public ImmutableArray<ClrGenerationData> GenerationTable { get; }
    public ImmutableArray<MemoryRange> GenerationalFinalizableObjects { get; }
    public ImmutableArray<ulong> FinalizationPointers { get; }
    public MemoryRange FinalizerQueueRoots { get; }
    public MemoryRange FinalizerQueueObjects { get; }
    public MemoryRange AllocationContext { get; }
    public ulong Allocated { get; }
    public ulong MarkArray { get; }
    public HeapMarkState State { get; }
    public ulong CurrentSweepPosition { get; }
    public ulong SavedSweepEphemeralSegment { get; }
    public ulong SavedSweepEphemeralStart { get; }
    public ulong BackgroundSavedLowestAddress { get; }
    public ulong BackgroundSavedHighestAddress { get; }
    public ulong EphemeralHeapSegment { get; }
    public ulong LowestAddress { get; }
    public ulong HighestAddress { get; }
    public ulong CardTable { get; }
    public bool HasPinnedObjectHeap { get; }
    public bool HasRegions { get; }
    public bool HasBackgroundGC { get; }
}
```

### ClrSegment

Contiguous region of GC heap memory.

```csharp
public sealed class ClrSegment
{
    // Properties
    public MemoryRange ObjectRange { get; }
    public MemoryRange CommittedMemory { get; }
    public MemoryRange ReservedMemory { get; }
    public ulong FirstObjectAddress { get; }
    public ulong LastObjectAddress { get; }
    public GCSegmentKind Kind { get; }
    public ClrSegmentFlags Flags { get; }
    public ulong Length { get; }
    public int LogicalHeap { get; }       // sub-heap index
    public ClrSubHeap SubHeap { get; }
    public bool IsLargeObjectSegment { get; }
    public bool IsEphemeralSegment { get; }

    // Methods
    public IEnumerable<ClrObject> EnumerateObjects();
    public Generation GetGeneration(ulong address);
}
```

### ClrGenerationData

Per-generation metadata within a sub-heap.

```csharp
public sealed class ClrGenerationData
{
    public ulong StartSegment { get; }
    public ulong AllocationStart { get; }
    public ulong AllocationContextPointer { get; }
    public ulong AllocationContextLimit { get; }
}
```

---

## 3. Object Model (Object Analysis Tools)

### ClrObject (struct)

Represents a single managed object on the heap. **Readonly struct**.

```csharp
public readonly struct ClrObject : IEquatable<ClrObject>, IEquatable<ClrValueType>
{
    // Properties
    public ulong Address { get; }
    public ClrType? Type { get; }
    public ulong Size { get; }
    public bool IsValid { get; }
    public bool IsNull { get; }
    public bool IsFree { get; }
    public bool IsBoxedValue { get; }
    public bool IsException { get; }
    public bool IsArray { get; }
    public bool IsDelegate { get; }
    public bool IsRuntimeType { get; }
    public bool ContainsPointers { get; }
    public SyncBlock? SyncBlock { get; }
    public bool IsComClassFactory { get; }
    public bool HasComCallableWrapper { get; }
    public bool HasRuntimeCallableWrapper { get; }

    // Field reading
    public T ReadField<T>(string fieldName) where T : unmanaged;
    public bool TryReadField<T>(string fieldName, out T value) where T : unmanaged;
    public ClrObject ReadObjectField(string fieldName);
    public bool TryReadObjectField(string fieldName, out ClrObject value);
    public string? ReadStringField(string fieldName);
    public bool TryReadStringField(string fieldName, out string? value);
    public ClrValueType ReadValueTypeField(string fieldName);
    public bool TryReadValueTypeField(string fieldName, out ClrValueType value);
    public T ReadBoxedValue<T>() where T : unmanaged;
    public ulong GetFieldAddress(string fieldName);

    // Reference enumeration
    public IEnumerable<ClrObject> EnumerateReferences(bool carefully = false, bool considerDependantHandles = true);
    public IEnumerable<ClrReference> EnumerateReferencesWithFields(bool carefully = false, bool considerDependantHandles = true);
    public IEnumerable<ulong> EnumerateReferenceAddresses(bool carefully = false, bool considerDependantHandles = true);

    // Conversions
    public ClrException? AsException();
    public ClrArray AsArray();
    public ClrDelegate AsDelegate();
    public ClrType? AsRuntimeType();
    public string? AsString();
    public ClrThinLock? GetThinLock();
    public ComCallableWrapper? GetComCallableWrapper();
    public RuntimeCallableWrapper? GetRuntimeCallableWrapper();
}
```

### ClrValueType (struct)

Embedded struct within a heap object.

```csharp
public struct ClrValueType : IEquatable<ClrValueType>
{
    // Properties
    public ulong Address { get; }
    public ClrType? Type { get; }
    public bool IsValid { get; }

    // Field reading (same pattern as ClrObject)
    public T ReadField<T>(string fieldName) where T : unmanaged;
    public bool TryReadField<T>(string fieldName, out T value) where T : unmanaged;
    public ClrObject ReadObjectField(string fieldName);
    public bool TryReadObjectField(string fieldName, out ClrObject value);
}
```

### ClrArray (struct)

Array-specific operations. Obtained via `ClrObject.AsArray()`.

```csharp
public readonly struct ClrArray : IEquatable<ClrArray>
{
    // Properties
    public ulong Address { get; }
    public ClrType? Type { get; }
    public int Length { get; }
    public int Rank { get; }

    // Methods
    public T GetValue<T>(int index) where T : unmanaged;
    public ClrObject GetObjectValue(int index);
    public ClrValueType GetStructValue(int index);
    public int GetLength(int dimension);
    public int GetLowerBound(int dimension);
}
```

### ClrDelegate (struct)

Delegate-specific operations. Obtained via `ClrObject.AsDelegate()`.

```csharp
public readonly struct ClrDelegate
{
    // Properties
    public ClrObject Object { get; }

    // Methods
    public ClrDelegateTarget GetDelegateTarget();
    public IEnumerable<ClrDelegateTarget> EnumerateDelegateTargets();
}
```

### ClrDelegateTarget

```csharp
public sealed class ClrDelegateTarget
{
    public ClrObject TargetObject { get; }
    public ClrMethod? Method { get; }
    public ulong MethodAddress { get; }
}
```

### ClrReference (struct)

Describes a reference from one object to another, with field context.

```csharp
public readonly struct ClrReference
{
    public ClrObject Object { get; }
    public int Offset { get; }
    public ClrInstanceField? Field { get; }
    public bool IsDependentHandle { get; }
    public bool IsField { get; }
    public bool IsArrayElement { get; }
}
```

---

## 4. Type System (Type Inspection Tools)

### ClrType (abstract)

Represents a managed type. Central type for type inspection.

```csharp
public abstract class ClrType
{
    // Identity
    public abstract string? Name { get; }
    public abstract ulong MethodTable { get; }
    public abstract int MetadataToken { get; }
    public abstract ClrModule? Module { get; }
    public abstract ClrHeap Heap { get; }

    // Relationships
    public abstract ClrType? BaseType { get; }
    public abstract ClrType? ComponentType { get; }         // array element type
    public abstract ClrElementType ElementType { get; }

    // Size
    public abstract int StaticSize { get; }                  // base instance size
    public abstract int ComponentSize { get; }               // per-element size (arrays/strings)
    public abstract bool ContainsPointers { get; }

    // Type predicates
    public abstract bool IsArray { get; }
    public abstract bool IsEnum { get; }
    public abstract bool IsException { get; }
    public abstract bool IsFinalizable { get; }
    public abstract bool IsFree { get; }
    public abstract bool IsInterface { get; }
    public abstract bool IsObjectReference { get; }
    public abstract bool IsPointer { get; }
    public abstract bool IsPrimitive { get; }
    public abstract bool IsString { get; }
    public abstract bool IsValueType { get; }
    public abstract bool IsAbstract { get; }
    public abstract bool IsSealed { get; }
    public abstract bool IsPublic { get; }
    public abstract bool IsPrivate { get; }
    public abstract bool IsInternal { get; }
    public abstract bool IsProtected { get; }
    public abstract bool IsDelegate { get; }
    public abstract bool IsRuntimeType { get; }
    public abstract bool IsCollectible { get; }
    public abstract bool IsShared { get; }
    public TypeAttributes TypeAttributes { get; }

    // Fields & methods
    public abstract ImmutableArray<ClrInstanceField> Fields { get; }
    public abstract ImmutableArray<ClrStaticField> StaticFields { get; }
    public abstract ImmutableArray<ClrThreadStaticField> ThreadStaticFields { get; }
    public abstract ImmutableArray<ClrMethod> Methods { get; }

    // Lookup
    public abstract ClrInstanceField? GetFieldByName(string name);
    public abstract ClrStaticField? GetStaticFieldByName(string name);

    // Navigation
    public abstract IEnumerable<ClrInterface> EnumerateInterfaces();
    public abstract IEnumerable<ClrGenericParameter> EnumerateGenericParameters();
    public abstract bool IsAssignableTo(ClrType? type);

    // Enum support
    public ClrEnum AsEnum();
}
```

### ClrField (abstract base)

Base class for all field types.

```csharp
public abstract class ClrField
{
    public abstract ClrType? ContainingType { get; }
    public abstract string? Name { get; }
    public abstract ClrType? Type { get; }
    public abstract ClrElementType ElementType { get; }
    public abstract int Offset { get; }
    public abstract int Size { get; }
    public abstract int Token { get; }
    public abstract FieldAttributes Attributes { get; }
    public bool IsPrimitive { get; }
    public bool IsValueType { get; }
    public bool IsObjectReference { get; }
}
```

### ClrInstanceField

Instance field — reads values from object addresses.

```csharp
public sealed class ClrInstanceField : ClrField
{
    public T Read<T>(ulong objRef, bool interior = false) where T : unmanaged;
    public ClrObject ReadObject(ulong objRef, bool interior = false);
    public ClrValueType ReadStruct(ulong objRef, bool interior = false);
    public string? ReadString(ulong objRef, bool interior = false);
    public ulong GetAddress(ulong objRef, bool interior = false);
}
```

### ClrStaticField

Static field — reads values per AppDomain.

```csharp
public sealed class ClrStaticField : ClrField
{
    public bool IsInitialized(ClrAppDomain appDomain);
    public ulong GetAddress(ClrAppDomain appDomain);
    public T Read<T>(ClrAppDomain appDomain) where T : unmanaged;
    public ClrObject ReadObject(ClrAppDomain appDomain);
    public ClrValueType ReadStruct(ClrAppDomain appDomain);
    public string? ReadString(ClrAppDomain appDomain);
}
```

### ClrThreadStaticField

Thread-static field — reads values per thread.

```csharp
public sealed class ClrThreadStaticField : ClrField
{
    public bool IsInitialized(ClrThread thread);
    public ulong GetAddress(ClrThread thread);
    public T Read<T>(ClrThread thread) where T : unmanaged;
    public ClrObject ReadObject(ClrThread thread);
    public ClrValueType ReadStruct(ClrThread thread);
    public string? ReadString(ClrThread thread);
}
```

### ClrMethod

Method metadata and JIT info.

```csharp
public sealed class ClrMethod
{
    // Properties
    public ClrType? Type { get; }
    public string? Name { get; }
    public string? Signature { get; }
    public ulong MethodDesc { get; }
    public ulong NativeCode { get; }
    public int MetadataToken { get; }
    public MethodCompilationType CompilationType { get; }
    public HotColdRegions HotColdInfo { get; }
    public ImmutableArray<ILToNativeMap> ILOffsetMap { get; }

    // Methods
    public ILInfo? GetILInfo();
    public int GetILOffset(ulong addr);
}
```

### ClrEnum

Enum helper — obtained via `ClrType.AsEnum()`.

```csharp
public sealed class ClrEnum
{
    public ClrType Type { get; }
    public ClrElementType ElementType { get; }
    public string[] GetEnumNames();
    public T GetEnumValue<T>(string name) where T : unmanaged;
}
```

### ClrInterface

```csharp
public sealed class ClrInterface
{
    public string? Name { get; }
    public ClrType? Type { get; }
}
```

---

## 5. Threading (Thread Analysis Tools)

### ClrThread

Managed thread with stack trace and exception access.

```csharp
public sealed class ClrThread : IEquatable<ClrThread>
{
    // Properties
    public ClrRuntime Runtime { get; }
    public ulong Address { get; }
    public uint OSThreadId { get; }
    public int ManagedThreadId { get; }
    public ClrThreadState State { get; }
    public GCMode GCMode { get; }
    public ClrAppDomain? CurrentAppDomain { get; }
    public ClrException? CurrentException { get; }
    public bool IsAlive { get; }
    public bool IsFinalizer { get; }
    public bool IsGc { get; }
    public uint LockCount { get; }
    public ulong StackBase { get; }
    public ulong StackLimit { get; }

    // Methods
    public IEnumerable<ClrStackFrame> EnumerateStackTrace();
    public IEnumerable<ClrStackFrame> EnumerateStackTrace(bool includeContext);
    public IEnumerable<ClrStackRoot> EnumerateStackRoots();
}
```

**Thread state predicates** (derived from `ClrThreadState` flags):
- `IsAlive` — thread not dead/unstarted
- `IsFinalizer` — finalizer thread
- `IsGc` — GC thread
- Background, threadpool worker, completion port, STA/MTA, etc. are encoded in `State` flags

### ClrStackFrame

Single frame in a managed stack trace.

```csharp
public sealed class ClrStackFrame
{
    public ClrThread Thread { get; }
    public ulong InstructionPointer { get; }   // RIP
    public ulong StackPointer { get; }         // RSP
    public ClrStackFrameKind Kind { get; }     // ManagedMethod, Runtime, Unknown
    public ClrMethod? Method { get; }
    public string? FrameName { get; }
    public ReadOnlySpan<byte> Context { get; }  // register context (when includeContext=true)
}
```

### ClrStackRoot

GC root located on a thread stack. Extends `ClrRoot`.

```csharp
public sealed class ClrStackRoot : ClrRoot
{
    public ClrStackFrame? StackFrame { get; }
    public string? RegisterName { get; }
    public int RegisterOffset { get; }
}
```

### ClrException

Exception object with inner exception chain.

```csharp
public sealed class ClrException
{
    // Properties
    public ClrThread? Thread { get; }
    public ulong Address { get; }
    public ClrType? Type { get; }
    public string? Message { get; }
    public int HResult { get; }
    public ClrException? Inner { get; }
    public ImmutableArray<ClrStackFrame> StackTrace { get; }

    // Methods
    public ClrObject AsObject();
    public override string ToString();
}
```

### ClrThreadPool

Thread pool diagnostics.

```csharp
public sealed class ClrThreadPool
{
    // Properties
    public bool UsingPortableThreadPool { get; }
    public bool UsingWindowsThreadPool { get; }
    public int CpuUtilization { get; }

    // Portable TP properties
    public int MinThreads { get; }
    public int MaxThreads { get; }
    public int IdleWorkerThreads { get; }
    public int ActiveWorkerThreads { get; }
    public int RetiredWorkerThreads { get; }
    public long CompletedWorkItemCount { get; }
    public int ThreadCount { get; }

    // Windows TP / IOCP properties
    public int WindowsThreadPoolThreadCount { get; }
    public int TotalCompletionPorts { get; }
    public int FreeCompletionPorts { get; }
    public int MaxFreeCompletionPorts { get; }
    public int CompletionPortCurrentLimit { get; }
    public int MaxCompletionPorts { get; }
    public int MinCompletionPorts { get; }

    // Legacy data
    public bool HasLegacyData { get; }

    // Methods
    public IEnumerable<HillClimbingLogEntry> EnumerateHillClimbingLog();
    public IEnumerable<LegacyThreadPoolWorkRequest> EnumerateLegacyWorkRequests();
}
```

### HillClimbingLogEntry (struct)

Thread pool tuning log entry.

```csharp
public readonly struct HillClimbingLogEntry
{
    public int TickCount { get; }
    public HillClimbingTransition StateOrTransition { get; }
    public int NewThreadCount { get; }
    public int SampleCount { get; }
    public float Throughput { get; }
}
```

---

## 6. GC Roots & Handles (Root Analysis Tools)

### ClrRoot

Base class for all GC root types.

```csharp
public class ClrRoot : IEquatable<ClrRoot>
{
    public ulong Address { get; }
    public ClrObject Object { get; }
    public ClrRootKind RootKind { get; set; }
    public bool IsInterior { get; }
    public bool IsPinned { get; }
}
```

### GCRoot

Utility for finding root paths to an object.

```csharp
public sealed class GCRoot
{
    // Usage pattern (from docs):
    // var gcRoot = new GCRoot(heap);
    // foreach (var path in gcRoot.EnumerateGCRoots(targetAddress, ...)) { ... }

    // The GCRoot class provides path-finding from roots to a target object.
    // Use ClrHeap.EnumerateRoots() for simple root enumeration.
}
```

**Note:** The primary root-finding patterns used by the MCP will be:
- `ClrHeap.EnumerateRoots()` — enumerate all GC roots
- `ClrObject.EnumerateReferences()` — walk the reference graph from an object
- Walking the chain: root → referenced objects → target

### ClrHandle

GC handle (extends ClrRoot). Represents an unmanaged-to-managed reference.

```csharp
public sealed class ClrHandle : ClrRoot
{
    public ClrHandleKind HandleKind { get; }
    public ulong Address { get; }
    public ClrObject Object { get; }
    public ClrType? Type { get; }
    public ClrType? DependentType { get; }
    public ClrObject DependentTarget { get; }
    public uint ReferenceCount { get; }       // for RefCounted handles
    public ClrAppDomain? AppDomain { get; }
    public bool IsPinned { get; }
    public bool IsStrong { get; }
}
```

---

## 7. Modules & AppDomains (Module Tools)

### ClrModule

Managed module (assembly/DLL loaded into the runtime).

```csharp
public sealed class ClrModule
{
    // Properties
    public ulong Address { get; }
    public ClrAppDomain? AppDomain { get; }
    public string? Name { get; }
    public string? AssemblyName { get; }
    public ulong AssemblyAddress { get; }
    public bool IsDynamic { get; }
    public bool IsPEFile { get; }
    public ulong ImageBase { get; }
    public ulong Size { get; }
    public ModuleLayout Layout { get; }
    public ulong MetadataAddress { get; }
    public ulong MetadataLength { get; }
    public ulong ThunkHeap { get; }
    public ulong LoaderAllocator { get; }
    public DebuggingModes DebuggingMode { get; }

    // Methods
    public IEnumerable<(ulong MethodTable, int Token)> EnumerateTypeDefToMethodTableMap();
    public ClrType? GetTypeByName(string name);
    public ClrType? ResolveToken(int typeDefToken);
    public IEnumerable<ClrNativeHeapInfo> EnumerateThunkHeap();
    public IEnumerable<ClrNativeHeapInfo> EnumerateLoaderAllocatorHeaps();
}
```

### ClrAppDomain

Application domain.

```csharp
public sealed class ClrAppDomain : IEquatable<ClrAppDomain>
{
    // Properties
    public ClrRuntime Runtime { get; }
    public ulong Address { get; }
    public int Id { get; }
    public string? Name { get; }
    public ImmutableArray<ClrModule> Modules { get; set; }
    public string? ConfigurationFile { get; }
    public string? ApplicationBase { get; }
    public ulong LoaderAllocator { get; }

    // Methods
    public IEnumerable<ClrNativeHeapInfo> EnumerateLoaderAllocatorHeaps();
}
```

---

## 8. Specialized Types

### SyncBlock

Monitor / COM interop sync block data.

```csharp
public sealed class SyncBlock
{
    public ulong Object { get; }
    public int Index { get; }
    public SyncBlockComFlags ComFlags { get; }
    public bool IsComCallWrapper { get; }
    public bool IsRuntimeCallWrapper { get; }
    public bool IsComClassFactory { get; }
    public bool IsMonitorHeld { get; }
    public ulong HoldingThreadAddress { get; }
    public int RecursionCount { get; }
    public int WaitingThreadCount { get; }
}
```

### ObjectCorruption

Describes heap corruption found during verification.

```csharp
public sealed class ObjectCorruption
{
    public ClrObject Object { get; }
    public int Offset { get; }
    public ObjectCorruptionKind Kind { get; }
    public int SyncBlockIndex { get; }
    public int ClrSyncBlockIndex { get; }
}
```

### ClrOutOfMemoryInfo

OOM diagnostics (available when dump captured during OOM).

```csharp
public sealed class ClrOutOfMemoryInfo
{
    public OutOfMemoryReason Reason { get; }
    public GetMemoryFailureReason GetMemoryFailure { get; }
    public bool IsLargeObjectHeap { get; }
    public ulong AllocSize { get; }
    public ulong AvailablePageFileMB { get; }
    public ulong GCIndex { get; }
    public ulong Size { get; }
}
```

### ClrNativeHeapInfo

Native heap region info.

```csharp
public sealed class ClrNativeHeapInfo
{
    public MemoryRange MemoryRange { get; }
    public NativeHeapKind Kind { get; }
    public ClrNativeHeapState State { get; }
    public int GCHeap { get; }
}
```

### ComCallableWrapper (CCW)

.NET object exposed to COM.

```csharp
public sealed class ComCallableWrapper
{
    public ulong Address { get; }
    public ulong IUnknown { get; }
    public ulong Object { get; }
    public ulong Handle { get; }
    public int RefCount { get; }
    public ImmutableArray<ComInterfaceData> Interfaces { get; }
}
```

### RuntimeCallableWrapper (RCW)

COM object wrapped for .NET.

```csharp
public sealed class RuntimeCallableWrapper
{
    public ulong Address { get; }
    public ulong IUnknown { get; }
    public ulong VTablePointer { get; }
    public ulong Object { get; }
    public int RefCount { get; }
    public bool IsDisconnected { get; }
    public ulong CreatorThreadAddress { get; }
    public ulong WinRTObject { get; }
    public ImmutableArray<ComInterfaceData> Interfaces { get; }
}
```

### ComInterfaceData (struct)

```csharp
public struct ComInterfaceData
{
    public ClrType? Type { get; }
    public ulong InterfacePointer { get; }
}
```

### ClrThinLock

Thin lock state on an object.

```csharp
public sealed class ClrThinLock
{
    public ClrThread? Thread { get; }
    public int Recursion { get; }
}
```

### MemoryRange (struct)

Address range utility.

```csharp
public struct MemoryRange
{
    public ulong Start { get; }
    public ulong End { get; }
    public ulong Length { get; }

    public bool Contains(ulong address);
    public bool Overlaps(MemoryRange other);
    public int CompareTo(ulong address);
    public static MemoryRange CreateFromLength(ulong start, ulong length);
}
```

### ClrJitManager

JIT compiler info.

```csharp
public sealed class ClrJitManager
{
    public ClrRuntime Runtime { get; }
    public ulong Address { get; }
    public CodeHeapKind Kind { get; }
    public IEnumerable<ClrNativeHeapInfo> EnumerateNativeHeaps();
}
```

### PdbInfo

PDB metadata for a module.

```csharp
public sealed class PdbInfo : IEquatable<PdbInfo>
{
    public Guid Guid { get; }
    public int Revision { get; }
    public string? Path { get; }
}
```

### DebugLibraryInfo

Debug library (DAC/DBI) metadata.

```csharp
public sealed class DebugLibraryInfo
{
    public DebugLibraryKind Kind { get; }
    public string? FileName { get; }
    public Architecture TargetArchitecture { get; }
    public SymbolProperties ArchivedUnder { get; }
    public int IndexFileSize { get; }
    public int IndexTimeStamp { get; }
    public ImmutableArray<byte> IndexBuildId { get; }
    public OSPlatform Platform { get; }
}
```

### ModuleInfo (abstract)

Base module information.

```csharp
public abstract class ModuleInfo
{
    public abstract ulong ImageBase { get; }
    public abstract string? FileName { get; }
    public abstract int IndexFileSize { get; }
    public abstract int IndexTimeStamp { get; }
    public abstract ImmutableArray<byte> BuildId { get; }
}
```

### Supporting Structs

```csharp
public struct HotColdRegions
{
    public ulong HotStart { get; }
    public uint HotSize { get; }
    public ulong ColdStart { get; }
    public uint ColdSize { get; }
}

public struct ILInfo
{
    public ulong Address { get; }
    public int Length { get; }
    public int LocalVarSignatureToken { get; }
    public int MaxStack { get; }
    public int Flags { get; }
}

public struct ILToNativeMap
{
    public int ILOffset { get; }
    public ulong StartAddress { get; }
    public ulong EndAddress { get; }
}

public struct LegacyThreadPoolWorkRequest
{
    public ulong Function { get; }
    public ulong Context { get; }
}

public struct ClrGenericParameter
{
    // Generic parameter metadata
}
```

---

## 9. Enums (Complete Values)

### ClrElementType
```csharp
public enum ClrElementType : int
{
    Unknown              = 0x00,
    Void                 = 0x01,
    Boolean              = 0x02,
    Char                 = 0x03,
    Int8                 = 0x04,
    UInt8                = 0x05,
    Int16                = 0x06,
    UInt16               = 0x07,
    Int32                = 0x08,
    UInt32               = 0x09,
    Int64                = 0x0A,
    UInt64               = 0x0B,
    Float                = 0x0C,
    Double               = 0x0D,
    String               = 0x0E,
    Pointer              = 0x0F,
    ByRef                = 0x10,
    Struct               = 0x11,
    Class                = 0x12,
    Var                  = 0x13,
    Array                = 0x14,
    GenericInstantiation = 0x15,
    NativeInt            = 0x18,
    NativeUInt           = 0x19,
    FunctionPointer      = 0x1B,
    Object               = 0x1C,
    SZArray              = 0x1D,
    MVar                 = 0x1E,
}
```

### ClrFlavor
```csharp
public enum ClrFlavor : int
{
    Desktop   = 0,   // .NET Framework
    Core      = 3,   // .NET Core / .NET 5+
    NativeAOT = 4,
}
```

### ClrHandleKind
```csharp
public enum ClrHandleKind : int
{
    WeakShort   = 0,
    WeakLong    = 1,
    Strong      = 2,
    Pinned      = 3,
    RefCounted  = 5,
    Dependent   = 6,
    AsyncPinned = 7,
    SizedRef    = 8,
    WeakWinRT   = 9,
}
```

### ClrRootKind
```csharp
public enum ClrRootKind : int
{
    None              = 0,
    FinalizerQueue    = 1,
    StrongHandle      = 2,
    PinnedHandle      = 3,
    Stack             = 4,
    RefCountedHandle  = 5,
    AsyncPinnedHandle = 7,
    SizedRefHandle    = 8,
}
```

### ClrStackFrameKind
```csharp
public enum ClrStackFrameKind : int
{
    Unknown       = -1,   // 0xFFFFFFFF
    ManagedMethod = 0,
    Runtime       = 1,
}
```

### ClrThreadState (Flags)
```csharp
[Flags]
public enum ClrThreadState : int
{
    TS_AbortRequested       = 0x00000001,
    TS_GCSuspendPending     = 0x00000002,
    TS_UserSuspendPending   = 0x00000004,
    TS_DebugSuspendPending  = 0x00000008,
    TS_Background           = 0x00000200,
    TS_Unstarted            = 0x00000400,
    TS_Dead                 = 0x00000800,
    TS_CoInitialized        = 0x00002000,
    TS_InSTA                = 0x00004000,
    TS_InMTA                = 0x00008000,
    TS_Aborted              = 0x00800000,
    TS_TPWorkerThread       = 0x01000000,
    TS_CompletionPortThread = 0x08000000,
    TS_AbortInitiated       = 0x10000000,
}
```

### ClrSegmentFlags
```csharp
[Flags]
public enum ClrSegmentFlags : ulong
{
    None     = 0x0,
    ReadOnly = 0x1,
    Swept    = 0x10,
}
```

### GCSegmentKind
```csharp
public enum GCSegmentKind : int
{
    Generation0 = 0,
    Generation1 = 1,
    Generation2 = 2,
    Large       = 3,
    Pinned      = 4,
    Frozen      = 5,
    Ephemeral   = 6,
}
```

### Generation
```csharp
public enum Generation : int
{
    Generation0 = 0,
    Generation1 = 1,
    Generation2 = 2,
    Large       = 3,
    Pinned      = 4,
    Frozen      = 5,
    Unknown     = 6,
}
```

### GCMode
```csharp
public enum GCMode : int
{
    Cooperative = 0,
    Preemptive  = 1,
}
```

### MethodCompilationType
```csharp
public enum MethodCompilationType : int
{
    None = 0,
    Jit  = 1,
    Ngen = 2,
}
```

### ObjectCorruptionKind
```csharp
public enum ObjectCorruptionKind : int
{
    None                             = 0,
    ObjectNotOnTheHeap               = 1,
    ObjectNotPointerAligned          = 2,
    ObjectTooLarge                   = 10,
    InvalidMethodTable               = 11,
    InvalidThinlock                  = 12,
    SyncBlockMismatch                = 13,
    SyncBlockZero                    = 14,
    ObjectReferenceNotPointerAligned = 100,
    InvalidObjectReference           = 101,
    FreeObjectReference              = 102,
    CouldNotReadMethodTable          = 200,
    CouldNotReadCardTable            = 201,
    CouldNotReadObject               = 202,
    CouldNotReadGCDesc               = 203,
}
```

### OutOfMemoryReason
```csharp
public enum OutOfMemoryReason : int
{
    None               = 0,
    Budget             = 1,
    CantCommit         = 2,
    CantReserve        = 3,
    LOH                = 4,
    LowMem             = 5,
    UnproductiveFullGC = 6,
}
```

### GetMemoryFailureReason
```csharp
public enum GetMemoryFailureReason : int
{
    None                   = 0,
    ReserveSegment         = 1,
    CommitSegmentBegin     = 2,
    CommitEphemeralSegment = 3,
    GrowTable              = 4,
    CommitTable            = 5,
}
```

### HillClimbingTransition
```csharp
public enum HillClimbingTransition : int
{
    Warmup             = 0,
    Initializing       = 1,
    RandomMove         = 2,
    ClimbingMove       = 3,
    ChangePoint        = 4,
    Stabilizing        = 5,
    Starvation         = 6,
    ThreadTimedOut     = 7,
    CooperativeBlocking = 8,
    Undefined          = 9,
}
```

### NativeHeapKind
```csharp
public enum NativeHeapKind : int
{
    Unknown              = 0,
    IndirectionCellHeap  = 1,
    LookupHeap           = 2,
    ResolveHeap          = 3,
    DispatchHeap         = 4,
    CacheEntryHeap       = 5,
    VtableHeap           = 6,
    LoaderCodeHeap       = 7,
    HostCodeHeap         = 8,
    StubHeap             = 9,
    HighFrequencyHeap    = 10,
    LowFrequencyHeap     = 11,
    ExecutableHeap       = 12,
    FixupPrecodeHeap     = 13,
    NewStubPrecodeHeap   = 14,
    ThunkHeap            = 15,
    HandleTable          = 16,
    GCBookkeeping        = 17,
    GCFreeRegion         = 18,
    GCFreeGlobalHugeRegion = 19,
    GCFreeGlobalRegion   = 20,
    GCFreeSohSegment     = 21,
    GCFreeUohSegment     = 22,
}
```

### CodeHeapKind
```csharp
public enum CodeHeapKind : int
{
    Loader  = 0,
    Host    = 1,
    Unknown = 2,
}
```

### DebugLibraryKind
```csharp
public enum DebugLibraryKind : int
{
    Dac = 0,
    Dbi = 1,
}
```

### StringCaching
```csharp
public enum StringCaching : int
{
    None   = 0,
    Cache  = 1,
    Intern = 2,
}
```

### SymbolProperties
```csharp
public enum SymbolProperties : int
{
    Self    = 0,
    Coreclr = 1,
}
```

### SyncBlockComFlags (Flags)
```csharp
[Flags]
public enum SyncBlockComFlags : byte
{
    None                 = 0x00,
    ComCallableWrapper   = 0x01,
    RuntimeCallableWrapper = 0x02,
    ComClassFactory      = 0x04,
}
```

### ModuleKind
```csharp
public enum ModuleKind : int
{
    Unknown            = 0,
    Other              = 1,
    PortableExecutable = 2,
    Elf                = 3,
    MachO              = 4,
}
```

### ModuleLayout
```csharp
public enum ModuleLayout : int
{
    Unknown = 0,
    Mapped  = 1,
    Flat    = 2,
    Loaded  = 4,
}
```

### ClrNativeHeapState
```csharp
// Values not documented in IL — likely internal enum for heap region tracking
```

### AbstractDac Enums (internal use)
```csharp
// Microsoft.Diagnostics.Runtime.AbstractDac namespace
public enum GCKind { Unknown = 0, Workstation = 1, Server = 2 }
public enum HeapMarkState { Marking = 0, Planning = 1, Free = 2 }
public enum AppDomainKind { Normal = 0, System = 1, Shared = 2 }
```

---

## 10. Critical Patterns & Gotchas

### Disposal Chain (MUST follow)
```
DataTarget.Dispose() → releases file locks on dump files
ClrRuntime.Dispose() → releases DAC resources
```
Failure to dispose = dump files locked until process exits.

### Architecture Constraint
Host process architecture **must** match dump architecture:
- x86 dump → x86 host process
- x64 dump → x64 host process
- ARM64 dump → ARM64 host process

`ClrInfo.CreateRuntime()` throws if architecture mismatches.

### Heap Walkability
Always check `heap.CanWalkHeap` before walking. Returns `false` if the process was mid-GC when the dump was taken. Partial/corrupted results may occur.

### Stack Trace Infinite Loop Guard
`ClrThread.EnumerateStackTrace()` can **infinite-loop** on corrupted stacks. Guard with:
1. Max iteration count (e.g., 1000 frames)
2. `StackPointer` progress check (must advance)

### Cache Flushing Invalidation
After `ClrRuntime.FlushCachedData()`:
- ALL previously obtained ClrMD objects are **invalid** (except `DataTarget` and `ClrRuntime`)
- Must re-query everything

### Nullability
Many properties return `null`. Always null-check:
- `ClrObject.Type` — null for invalid objects
- `ClrThread.CurrentException` — null when no exception
- `ClrMethod.Name` / `ClrMethod.Signature` — can be null
- `ClrModule.Name` — can be null for dynamic modules
- `ClrType.Name` — can be null
- `ClrType.BaseType` — null for `System.Object`

### Thread Safety
- `ClrRuntime.IsThreadSafe` indicates support for concurrent calls
- However, `mscordaccore.dll` global lock means minimal parallelism benefit
- Safe to make concurrent calls, but they serialize internally

### Large Heap Performance
- Production dumps can have millions of objects
- Full `EnumerateObjects()` takes significant time and memory
- Always use pagination (`maxResults` params in MCP tools)
- Consider `CacheOptions` to limit memory usage

### Object Validity
- Always check `ClrObject.IsValid` before accessing fields
- `ClrObject.IsFree` indicates free space, not a real object
- Invalid objects may have null `Type`

### ClrObject is a Struct
`ClrObject` and `ClrValueType` are **value types** (structs), not reference types. They are lightweight wrappers around an address + type reference. Creating them is cheap.

### Static Variables Are NOT Roots
Static variables are always reachable but the GC doesn't report them as explicit root edges. `ClrHeap.EnumerateRoots()` does not include static variable roots.

### Utilities Assembly NOT Needed
`Microsoft.Diagnostics.Runtime.Utilities` is Windows-specific DbgEng integration. Not needed for standalone MCP dump analysis. Depend only on the main `Microsoft.Diagnostics.Runtime` package.
