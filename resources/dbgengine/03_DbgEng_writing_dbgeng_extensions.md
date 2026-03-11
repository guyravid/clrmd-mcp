# Writing DbgEng Extensions

Source: https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/writing-dbgeng-extensions  
Last fetched: 2026-03-10

---

## What Are DbgEng Extensions?

DbgEng extensions are specialized DLLs that extend the Windows debugger engine's functionality by implementing custom debugging commands and callback functions.

Extension code can use:
- C++ interfaces from `dbgeng.h`
- C functions from `wdbgexts.h`

---

## Design Guide Articles

- [Anatomy of a DbgEng Extension DLL](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/anatomy-of-a-dbgeng-extension-dll)
- [Using Clients and the Engine](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/using-clients-and-the-engine)
- [Writing DbgEng Extension Code](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/writing-dbgeng-extension-code)
- [Building DbgEng Extensions](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/building-dbgeng-extensions)

---

## Full Reference

For the complete `dbgeng.h` reference, see:  
[DbgEng Extension Reference](https://learn.microsoft.com/en-us/windows-hardware/drivers/ddi/dbgeng/)

---

## Notes

- Build all extensions with **Visual Studio**.
- Sample extensions included with Debugging Tools for Windows (custom install → SDK component): `sdk\samples\` subdirectory.
