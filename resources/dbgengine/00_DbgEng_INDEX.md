# Debugger Engine and Extension APIs — Reference Index

Source: https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/debugger-engine-and-extension-apis  
Last fetched: 2026-03-10

---

## Overview

This documentation describes how to use interfaces provided by the debugger engine to write extensions that run in WinDbg, KD, CDB, and NTSD. Extensions can be used for user-mode or kernel-mode debugging.

The debugger engine API is specified by the prototypes in the header file **dbgeng.h**.

---

## Files in This Reference Set

| File | Topic |
|------|-------|
| `01_debugger_engine_overview.md` | Debugger Engine Overview — concepts, targets, events, breakpoints, symbols, memory, threads/processes |
| `02_using_debugger_engine_api.md` | Using the Debugger Engine API — API overview and reference links |
| `03_writing_dbgeng_extensions.md` | Writing DbgEng Extensions — anatomy, clients, code, building |
| `04_engextcpp_extensions.md` | EngExtCpp Extensions — design guide and reference |
| `05_writing_wdbgexts_extensions.md` | Writing WdbgExts Extensions — overview, callbacks, macros, code, building |
| `06_customizing_output_dml.md` | Customizing Debugger Output Using DML — full DML tag reference + dbgeng interface additions |
| `07_javascript_debugger_scripting.md` | JavaScript Debugger Scripting — providers, commands, scripting, visualizers, debugging JS |
| `08_kdnet_extensibility_modules.md` | Develop KDNET Transport Extensibility Modules — imports, exports, naming, debugging KDNET modules |

---

## Extension DLL Types Summary

| Type | Header | Can use WdbgExts API |
|------|--------|----------------------|
| DbgEng extension DLLs | `dbgeng.h` | Yes |
| EngExtCpp extension DLLs | `engextcpp.h` + `dbgeng.h` | Yes |
| WdbgExts extension DLLs | `wdbgexts.h` | Only (exclusive) |

- **DbgEng API**: Can create extensions OR stand-alone applications.
- **WdbgExts API**: Subset of DbgEng; extensions only.
- All extensions should be compiled with **Visual Studio**.
- Sample extensions: `sdk\samples\` subdirectory of Debugging Tools for Windows.
