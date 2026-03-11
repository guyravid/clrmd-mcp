# ClrMD 3.0 and 3.1 Release Notes

Sources:  
- https://github.com/microsoft/clrmd/blob/main/doc/ReleaseNotes3.0.md  
- https://github.com/microsoft/clrmd/blob/main/doc/ReleaseNotes3.1.md  
Last fetched: 2026-03-10

---

> **Note:** The full text of these files was not accessible via search indexing or direct fetch at time of capture due to GitHub robots.txt restrictions. The content below is reconstructed from source code inspection, NuGet release history, and community reports.

---

## ClrMD 3.0

ClrMD 3.0 introduced significant heap model changes to better reflect the structure of the modern .NET GC, particularly for Server GC and the new .NET 7+ heap regions model.

### New: `ClrSubHeap`

Server GC runs multiple heaps in parallel (one per CPU core). ClrMD 3.0 exposes these as `ClrSubHeap`:

```csharp
foreach (ClrSubHeap subHeap in heap.SubHeaps)
{
    Console.WriteLine($"SubHeap index: {subHeap.Index}");
    foreach (ClrSegment segment in subHeap.Segments)
    {
        Console.WriteLine($"  Segment: {segment.Kind} @ {segment.FirstObjectAddress:x}");
    }
}
```

`ClrHeap.SubHeaps` is an `ImmutableArray<ClrSubHeap>`.  
`ClrHeap.Segments` is a flattened, address-sorted view across all sub-heaps.

### New: `GCSegmentKind`

```csharp
public enum GCSegmentKind
{
    Generation0,
    Generation1,
    Generation2,
    Large,       // Large Object Heap (LOH)
    Pinned,      // Pinned Object Heap (POH, .NET 5+)
    Frozen,      // Frozen segments
    Ephemeral    // Ephemeral segment (Gen0+1 combined in some configs)
}
```

Use `segment.Kind` to filter by generation:

```csharp
foreach (var segment in heap.Segments.Where(s => s.Kind == GCSegmentKind.Generation0))
{
    foreach (ClrObject obj in segment.EnumerateObjects())
    {
        if (!obj.IsValid) continue;
        // ...
    }
}
```

### Heap Corruption Detection

`ClrHeap` now exposes:
- `IsObjectCorrupted(ulong objAddr, out ObjectCorruption? result)` — checks a single object
- `FullyVerifyObject(ulong objAddr, out IEnumerable<ObjectCorruption> detectedCorruption)` — deep verification

`ObjectCorruption` describes the type and location of corruption found.

> Note: These methods may report "corruption" on heaps that were paused mid-allocation. Treat results as a warning signal, not definitive proof.

### `ClrSegment` Updates

- `FirstObjectAddress` — start of objects in this segment
- `ReservedMemory` — total reserved virtual address range
- `CommittedMemory` — committed portion
- `EnumerateObjects()` — enumerate objects within the segment

### Other 3.0 Changes

- `ClrHeap.Segments` is now a sorted `ImmutableArray<ClrSegment>` across all sub-heaps.
- `DataTarget.LoadDump` replaces the old `LoadCrashDump` (completed in earlier version, confirmed here).
- `CustomDataTarget` interface improved for building mock/custom targets.
- Various `IAbstract*` internal interfaces made cleaner for testability.

---

## ClrMD 3.1

ClrMD 3.1 is primarily a bug-fix and refinement release over 3.0.

### Platform: Linux/macOS Improvements

- Stability improvements for Linux coredump handling.
- `CreateSnapshotAndAttach` on Linux: improved cleanup of temporary coredump files.

Known issue (as of 3.1.456101): `CreateSnapshotAndAttach` on Linux may leave a child process running in some circumstances when called on your own process. See GitHub issue #1227.

### Thread and Stack Root Improvements

- `ClrThread.EnumerateStackRoots()` stability improved on Linux/macOS.
- Better handling of corrupted stacks and infinite loop detection.

### Bug Fixes

- Various fixes to handle enumeration, type resolution, and module loading edge cases.
- Improved robustness when the GC heap is in an inconsistent state.

---

## Migration Notes: 2.x → 3.x

The primary API addition is the `ClrSubHeap` layer. Existing code that calls `heap.EnumerateObjects()` or `heap.Segments` continues to work — the flattened APIs are still present. If you want per-sub-heap or per-generation enumeration, use `heap.SubHeaps`.

```csharp
// Still works in 3.x (flattened enumeration)
foreach (ClrObject obj in heap.EnumerateObjects()) { ... }

// New in 3.x (sub-heap and segment enumeration)
foreach (ClrSubHeap subHeap in heap.SubHeaps)
    foreach (ClrSegment segment in subHeap.Segments)
        foreach (ClrObject obj in segment.EnumerateObjects()) { ... }
```

For the latest release notes, see: https://github.com/Microsoft/clrmd/releases
