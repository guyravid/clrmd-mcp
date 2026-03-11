# Debugger Engine Overview

Source: https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/debugger-engine-overview  
Last fetched: 2026-03-10

---

## What Is the Debugger Engine?

The **debugger engine** (`DbgEng.dll`), typically referred to as the *engine*, provides an interface for examining and manipulating debugging targets in **user mode** and **kernel mode** on Microsoft Windows.

Capabilities:
- Acquire targets
- Set breakpoints
- Monitor events
- Query symbols
- Read and write to memory
- Control threads and processes in a target

---

## Debugger Engine Applications

You can use the debugger engine to write:
- **Debugger extension libraries**
- **Stand-alone applications** (called *debugger engine applications*)

A debugger engine application that uses the full functionality of the engine is called a **debugger**. WinDbg, CDB, NTSD, and KD are all debuggers built on the engine.

---

## Engine Concepts

- [Debugging Session and Execution Model](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/debugging-session-and-execution-model)
- [Client Objects](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/client-objects)
- [Input and Output](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/input-and-output)

---

## Examining and Manipulating Targets

- [Targets](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/targets)
- [Events](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/events)
- [Breakpoints](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/breakpoints3)
- [Symbols](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/symbols)
- [Memory](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/memory)
- [Threads and Processes](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/threads-and-processes)

---

## Notes on Documentation Completeness

This is a preliminary document and is currently incomplete. For undocumented concepts, refer to:
- [Debugging Techniques](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/debugging-techniques)
- The [`Execute`](https://learn.microsoft.com/en-us/windows-hardware/drivers/ddi/dbgeng/nf-dbgeng-idebugcontrol3-execute) method for undocumented functionality via individual debugger commands.
