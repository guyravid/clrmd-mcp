# EngExtCpp Extensions

Source: https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/engextcpp-extensions  
Last fetched: 2026-03-10

---

## What Are EngExtCpp Extensions?

EngExtCpp extension DLLs are based on the prototypes in **both** `engextcpp.h` and `dbgeng.h`.

Each DLL of this type may export DbgEng extension commands. These extension commands use:
- The Debugger Engine API
- The EngExtCpp extension framework
- Optionally, the WdbgExts API

---

## Resources

- [EngExtCpp Extension Design Guide](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/engextcpp-extension-design-guide)
- [EngExtCpp Extension Reference](https://learn.microsoft.com/en-us/windows-hardware/drivers/ddi/engextcpp/index)

---

## Comparison with Other Extension Types

| Feature | DbgEng | EngExtCpp | WdbgExts |
|---------|--------|-----------|----------|
| Header(s) | `dbgeng.h` | `engextcpp.h` + `dbgeng.h` | `wdbgexts.h` |
| Framework | Raw COM | C++ wrapper framework | C macros |
| WdbgExts API | Optional | Optional | Required/only |
| Stand-alone app | Yes | Yes | No |
