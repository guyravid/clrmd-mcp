# Writing WdbgExts Extensions

Source: https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/writing-wdbgexts-extensions  
Last fetched: 2026-03-10

---

## What Are WdbgExts Extensions?

WdbgExts extensions are the **original** type of debugger extensions. They are less powerful than DbgEng extensions, but still offer a wide range of functionality for user-mode or kernel-mode debugging on Windows.

Header: `wdbgexts.h`  
Sample: **simplext** — found at `sdk\samples\simplext\` in a full Debugging Tools for Windows installation.

---

## Design Guide Articles

- [WdbgExts Extension API Overview](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/wdbgexts-extension-api-overview)
- [32-Bit Pointers and 64-Bit Pointers](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/32-bit-pointers-and-64-bit-pointers)
- [Using WdbgExts Extension Callbacks](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/using-wdbgexts-extension-callbacks)
- [Using the DECLARE_API Macro](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/using-the-declare-api-macro)
- [Writing WdbgExts Extension Code](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/writing-wdbgexts-extension-code)
- [Building WdbgExts Extensions](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/building-wdbgexts-extensions)

---

## Full Reference

For the complete `wdbgexts.h` reference, see:  
[WdbgExts Extension Reference](https://learn.microsoft.com/en-us/windows-hardware/drivers/ddi/wdbgexts/)
