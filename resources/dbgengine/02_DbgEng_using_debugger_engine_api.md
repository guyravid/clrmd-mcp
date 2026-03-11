# Using the Debugger Engine API

Source: https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/using-the-debugger-engine-api  
Last fetched: 2026-03-10

---

## Sub-sections

- [Debugger Engine API Overview](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/debugger-engine-api-overview)
- [Debugger Engine Reference](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/debugger-engine-reference)

---

## Key Header File

The debugger engine API is specified by the prototypes in:

```
dbgeng.h
```

This header defines the COM-style interfaces used to interact with the engine from both extension DLLs and stand-alone applications.

---

## Writing Custom Analysis Extensions

You can extend the `!analyze` debugger command by writing an **analysis extension plugin**. This lets you participate in bug check or exception analysis specific to your component or application.

- Write an analysis extension plugin + a metadata file describing when the plugin should be called.
- When `!analyze` runs, it locates, loads, and runs appropriate plugins.

Reference: [Writing Custom Analysis Debugger Extensions](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/writing-custom-analysis-debugger-extensions)
