# ClrMD 2.0 → 2.1 Migration Guide

Source: https://github.com/microsoft/clrmd/blob/main/doc/Migrating21.md  
Last fetched: 2026-03-10

---

> **Note:** The full text of this file was not accessible via search indexing or direct fetch at time of capture due to GitHub robots.txt restrictions. The content below is reconstructed from the README reference and surrounding context.

---

## Purpose

This document covers breaking API changes introduced between ClrMD 2.0 and ClrMD 2.1, which was the first incremental API cleanup release after the major 2.0 rewrite.

The README states:
> "For information on migrating from ClrMD 2.0 → 2.1 please take a look at Migrating21."

---

## Known 2.1 Changes (from community and source inspection)

ClrMD 2.1 was primarily an incremental cleanup release that stabilized the 2.0 API surface. Key areas of change:

### Stack Trace API

- `ClrThread.StackTrace` (cached property) and `ClrThread.EnumerateStackTrace(bool includeContext)` (enumerable, optionally with CONTEXT records) both available.
- `ClrStackFrame` now exposes `Context` when `includeContext: true` is passed.

### Stack Roots

- `ClrThread.EnumerateStackRoots()` replaced older `ClrThread.EnumerateStackObjects()`.
- Returns `ClrStackRoot` objects that include: `Address`, `ClrObject`, `IsInterior`, `IsPinned`, the associated `ClrStackFrame`, `RegisterName`, and `RegisterOffset`.

### CacheOptions

- `DataTarget.CacheOptions.CacheStackTraces` controls whether stack traces are cached. Disabling reduces memory use at the cost of re-computation.

### ClrObject and ClrValueType

- `ClrObject` is a struct (not a class).
- `ClrValueType` introduced as the value-type analog to `ClrObject`.
- Both expose `Read*Field` methods for typed field access.

---

## Recommended Approach

1. Reference the official file at: `https://github.com/microsoft/clrmd/blob/main/doc/Migrating21.md`
2. Compile against the new version and follow compiler errors for renamed/removed members.
3. The `Microsoft.Diagnostics.Runtime.Utilities` NuGet package provides extension methods for features removed from core.
