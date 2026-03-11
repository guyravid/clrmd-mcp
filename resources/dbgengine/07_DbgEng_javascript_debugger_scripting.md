# JavaScript Debugger Scripting

Source: https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/javascript-debugger-scripting  
Last fetched: 2026-03-10

---

## Overview

The JavaScript debugger scripting provider bridges JavaScript to the debugger's internal object model. Scripts can:
- Provide new functions to the debugger's expression evaluator
- Modify the object model of the debugger
- Act as visualizers (similar to NatVis)

**Provider DLL:** `JsProvider.dll`  
**ECMAScript version:** ECMAScript 6 (ES6 classes and features supported)

When loaded via `.scriptload`, root code executes, names are bridged into `dx Debugger` namespace, and the script stays resident until unloaded.

**IntelliSense definition file** (for VS Code):  
`C:\Program Files (x86)\Windows Kits\10\Debuggers\x64\winext\JsProvider.d.ts`  
Add `/// <reference path="JSProvider.d.ts" />` to your script to enable IntelliSense.

---

## Loading the Provider

```
0:000> .scriptproviders
Available Script Providers:
    NatVis (extension '.NatVis')
    JavaScript (extension '.js')
```

---

## Script Commands

| Command | Description |
|---------|-------------|
| `.scriptproviders` | List all loaded script providers |
| `.scriptload <path>` | Load a script and run root code + `initializeScript` |
| `.scriptrun <path>` | Load a script and run root code + `initializeScript` + `invokeScript` |
| `.scriptunload <path>` | Unload a script, calls `uninitializeScript` |
| `.scriptlist` | List all loaded scripts |
| `.scriptdebug <path>` | Start interactive script debugger (requires running as Administrator) |

---

## Special Script Functions

### `initializeScript()`
Called after root code executes when the script loads. Returns a JavaScript array of registration objects telling the provider how to modify the debugger object model.

```javascript
function initializeScript() {
    host.diagnostics.debugLog("***> initializeScript was called\n");
}
```

### `invokeScript()`
Called by `.scriptload` and `.scriptrun`. Primary script method.

```javascript
function invokeScript() {
    host.diagnostics.debugLog("***> invokeScript was called\n");
}
```

### `uninitializeScript()`
Called when a script is unloaded. Should undo any imperative object model changes.

```javascript
function uninitializeScript() {
    host.diagnostics.debugLog("***> uninitialize was called\n");
}
```

### Function Call Summary by Command

| Function | `.scriptload` | `.scriptrun` | `.scriptunload` |
|----------|:---:|:---:|:---:|
| root | ✓ | ✓ | |
| `initializeScript` | ✓ | ✓ | |
| `invokeScript` | | ✓ | |
| `uninitializeScript` | | | ✓ |

---

## Hello World Example

```javascript
// Prints Hello World on script load
function initializeScript() {
    host.diagnostics.debugLog("***> Hello World! \n");
}
```

```
0:000> .scriptload c:\WinDbg\Scripts\HelloWorld.js
JavaScript script successfully loaded from 'c:\WinDbg\Scripts\HelloWorld.js'
***> Hello World!
```

---

## Calling Debugger Commands from Script

```javascript
"use strict";
function RunCommands() {
    var ctl = host.namespace.Debugger.Utility.Control;
    var output = ctl.ExecuteCommand("u");
    for (var line of output) {
        host.diagnostics.debugLog("  ", line, "\n");
    }
}
```

---

## Creating a JavaScript Visualizer

Prototype or ES6 class registered via `host.typeSignatureRegistration`:

```javascript
function initializeScript() {
    class myVisualizer {
        *[Symbol.iterator]() {
            var size = this.m_size;
            var ptr = this.m_pValues;
            for (var i = 0; i < size; ++i) {
                yield ptr.dereference();
                ptr = ptr.add(1);
            }
        }
    }
    return [new host.typeSignatureRegistration(myVisualizer, "Simple1DArray")];
}
```

All properties/methods whose names do **not** start with `__` appear in the visualization. Objects can be made iterable via `[Symbol.iterator]` and indexable via `getDimensionality`, `getValueAt`, `setValueAt`.

---

## Conditional Breakpoints with JavaScript

```
bp notepad!ShowOpenSaveDialog ".scriptrun C:\\WinDbg\\Scripts\\DebugHandler.js"
```

Script can call `ctl.ExecuteCommand("gc")` to continue execution or do nothing to break.

---

## 64-Bit Values in JavaScript

JavaScript can only store numbers up to **53 bits** of precision. Native 64-bit values enter JavaScript as a **library type** (not a JS number) to avoid precision loss.

### Auto-Conversion
Used in math operations — throws an exception if loss of precision would occur.

### Precision-Safe Methods on 64-Bit Library Type

| Method | Description |
|--------|-------------|
| `.asNumber()` | Convert to JS number; throws if precision lost |
| `.convertToNumber()` | Convert to JS number; no exception |
| `.getLowPart()` | Lower 32 bits as JS number |
| `.getHighPart()` | Upper 32 bits as JS number |
| `.add(value)` | Add and return result |
| `.subtract(value)` | Subtract and return result |
| `.multiply(value)` | Multiply and return result |
| `.divide(value)` | Divide and return result |
| `.bitwiseAnd(value)` | Bitwise AND |
| `.bitwiseOr(value)` | Bitwise OR |
| `.bitwiseXor(value)` | Bitwise XOR |
| `.bitwiseShiftLeft(value)` | Left shift |
| `.bitwiseShiftRight(value)` | Right shift |
| `.toString([radix])` | Convert to string in given radix |
| `.compareTo(value)` | Compare two 64-bit values |

### 64-Bit Comparison Notes
The 64-bit library type is an object. `==` compares by value reference (tracked by the engine) — works correctly for equality. `<` forces auto-conversion and may throw.

---

## Script Debugger Commands (`.scriptdebug`)

```
>>> Debug [ScriptName <No Position>] >.help
```

| Command | Description |
|---------|-------------|
| `bp <line>:<col>` | Set breakpoint at line/column |
| `bp <function>` | Set breakpoint at function |
| `bpc` | Set breakpoint at current location |
| `bl` | List breakpoints |
| `bc <id>` | Clear breakpoint |
| `bd <id>` | Disable breakpoint |
| `be <id>` | Enable breakpoint |
| `g` | Continue |
| `p` | Step over |
| `t` | Step in |
| `gu` | Step out |
| `k` | Stack trace |
| `dv` | Display local variables |
| `? <expr>` / `?? <expr>` | Evaluate expression |
| `sx` | List available events/exceptions |
| `sxe <event>` | Enable break on event |
| `sxd <event>` | Disable break on event |
| `.frame <index>` | Switch to frame |
| `.f+` / `.f-` | Next/previous frame |
| `.attach <scriptId>` | Attach debugger to script |
| `.detach [<scriptId>]` | Detach debugger from script |
| `q` | Exit script debugger |

### Debuggable Events

| Event | Description |
|-------|-------------|
| `ab` | Break on script abort |
| `eh` | Break on any thrown exception |
| `en` | Break on entry to the script |
| `uh` | Break on unhandled exception (active by default) |

---

## See Also

- [JavaScript Debugger Example Scripts](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/javascript-debugger-example-scripts)
- [Native Objects in JavaScript Extensions](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/native-objects-in-javascript-extensions)
