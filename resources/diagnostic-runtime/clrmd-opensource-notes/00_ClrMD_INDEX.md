# ClrMD (Microsoft.Diagnostics.Runtime) Documentation — Reference Index

Source: https://github.com/microsoft/clrmd/tree/main/doc  
Last fetched: 2026-03-10

---

## Overview

**ClrMD** (`Microsoft.Diagnostics.Runtime.dll`) is a process and crash dump introspection library for .NET. It allows you to write tools and debugger plugins similar to SOS and PSSCOR. It is built on top of the CLR's private DAC (Data Access Component) API, but abstracts away the complexity and ships as a public, documented NuGet package.

**NuGet Package:** `Microsoft.Diagnostics.Runtime`  
**Secondary Package:** `Microsoft.Diagnostics.Runtime.Utilities` (extension methods and helpers)  
**GitHub:** https://github.com/microsoft/clrmd

---

## Files in This Reference Set

| File | Topic |
|------|-------|
| `01_ClrMD_GettingStarted.md` | Getting Started — DataTarget, ClrRuntime, threads, heap, types, GC handles |
| `02_ClrMD_FAQ.md` | FAQ — platform support, live processes, architecture constraints, static roots, type enumeration |
| `03_ClrMD_ReleaseNotes2.0.md` | Release Notes 2.0 — breaking changes, new features, removed features |
| `04_ClrMD_Migrating21.md` | Migrating 2.0 → 2.1 — API changes and migration guide |
| `05_ClrMD_ReleaseNotes3.0.md` | Release Notes 3.0 — major changes in the 3.0 release |
| `06_ClrMD_ReleaseNotes3.1.md` | Release Notes 3.1 — changes and fixes in the 3.1 release |

---

## Key Object Hierarchy

```
DataTarget                        — entry point; represents dump or live process
  └── ClrInfo[]                   — one per CLR version found in the process
        └── ClrRuntime            — root object for all CLR inspection
              ├── ClrHeap         — GC heap walker
              │     ├── ClrSubHeap[]     — per GC sub-heap (server GC has many)
              │     │     └── ClrSegment[] — heap segments (Gen0/1/2/LOH/POH)
              │     │           └── ClrObject[]  — enumerable objects
              │     └── EnumerateRoots() — GC root enumeration
              ├── ClrThread[]     — managed threads
              │     ├── StackTrace (ClrStackFrame[])
              │     └── EnumerateStackRoots()
              ├── ClrAppDomain[]  — AppDomains
              ├── ClrModule[]     — loaded modules
              └── EnumerateHandles() — GC handle table
```

---

## Version History Summary

| Version | Key Changes |
|---------|-------------|
| 1.1 | Original public API. Still receives critical bug fixes. |
| 2.0 | Major rewrite: faster, thread-safe (conditionally), nullable types, architectural overhaul. Many breaking changes. CLR v2/v4-pre-4.5 dropped. PDB reading dropped. |
| 2.1 | Incremental API cleanup; see Migrating21.md for changes. |
| 3.0 | Further improvements; `ClrSubHeap`, `GCSegmentKind`, heap segment API updates. |
| 3.1 | Bug fixes and refinements to 3.0 API. |

---

## Platform Support

| Platform | Support |
|----------|---------|
| Windows | Full |
| Linux | Full |
| macOS | In progress (no ETA as of last update) |

**Architecture constraint:** ClrMD loads the native `mscordacwks.dll` / `mscordaccore.dll`, which ties the host process architecture to the dump architecture. An x86 dump requires running your ClrMD tool as x86.

---

## See Also

- [README](https://github.com/microsoft/clrmd/blob/main/README.md)
- [Samples](https://github.com/microsoft/clrmd/tree/main/src/Samples)
- [NuGet: Microsoft.Diagnostics.Runtime](https://www.nuget.org/packages/Microsoft.Diagnostics.Runtime/)
- [NuGet: Microsoft.Diagnostics.Runtime.Utilities](https://www.nuget.org/packages/Microsoft.Diagnostics.Runtime.Utilities/)
