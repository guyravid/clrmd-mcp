# Develop KDNET Transport Extensibility Modules

Source: https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/how-to-develop-kdnet-extensibility-modules  
Last fetched: 2026-03-10

---

## KDNET Overview

KDNET is a kernel debug transport that enables kernel debugging of Windows over a network. The hardware support layer is a separate module (a **KDNET extensibility module**) from the packet processing and kernel interface layer.

- KDNET is the **only** transport that can be extended via a separate hardware driver extensibility module DLL.
- All other kernel transport DLLs (`kdcom.dll`, `kd1394.dll`, `kdusb.dll`, etc.) will eventually be deprecated.
- Two interface types:
  - **Packet-based** — for NICs, USB, wireless hardware
  - **Byte-based** — for serial hardware

### Critical Design Constraints

- Modules are called when the system is holding off further code execution (other processors locked in IPI, interrupts disabled).
- Must be **single-threaded**. No spinlocks, mutexes, gates, or any Windows synchronization mechanism.
- Must be as simple and bug-free as possible — cannot be debugged with the kernel debugger while in production.

---

## Naming Conventions

### PCI-Based Devices

```
kd_YY_XXXX.dll
```
Where `XXXX` = PCI vendor ID (hex), `YY` = PCI class code (hex).

Examples:
- `kd_02_8086.dll` — Intel (class 0x02 = network)
- `kd_02_14e4.dll` — Broadcom
- `kd_02_10ec.dll` — Realtek

### DBG2 Table Devices (Non-PCI)

```
kd_XXXX_YYYY.dll
```
Where `XXXX` = DBG2 PortType (hex), `YYYY` = DBG2 PortSubtype (hex).

| PortType | Hardware |
|----------|----------|
| `8000` | Serial |
| `8001` | 1394 |
| `8002` | USB |
| `8003` | NET |

Contact kdnet@microsoft.com to reserve serial or USB subtypes.

---

## Imports and Exports

- **One explicit export:** `KdInitializeLibrary` only (via `.def` file).
- **No explicit imports** — all callable routines are passed via an import table in `KdInitializeLibrary`.

Include `kdnetextensibility.h` properly to remap routine calls through the import table.

### Allowed Routines (via Import Table)

#### Memory-Mapped Device I/O
`READ_REGISTER_UCHAR`, `READ_REGISTER_USHORT`, `READ_REGISTER_ULONG`, `WRITE_REGISTER_UCHAR`, `WRITE_REGISTER_USHORT`, `WRITE_REGISTER_ULONG` (+ 64-bit variants on 64-bit platforms)

#### Device IO Port Access
`READ_PORT_UCHAR`, `READ_PORT_USHORT`, `READ_PORT_ULONG`, `WRITE_PORT_UCHAR`, `WRITE_PORT_USHORT`, `WRITE_PORT_ULONG`

#### Additional Routines

```c
PHYSICAL_ADDRESS KdGetPhysicalAddress(__in PVOID Va);
VOID KeStallExecutionProcessor(__in ULONG Microseconds);
ULONG KdGetPciDataByOffset(__in ULONG BusNumber, __in ULONG SlotNumber, __out PVOID Buffer, __in ULONG Offset, __in ULONG Length);
ULONG KdSetPciDataByOffset(__in ULONG BusNumber, __in ULONG SlotNumber, __in PVOID Buffer, __in ULONG Offset, __in ULONG Length);
VOID KdSetDebuggerNotPresent(__in BOOLEAN NotPresent);
VOID PoSetHiberRange(_In_opt_ PVOID MemoryMap, _In_ ULONG Flags, _In_ PVOID Address, _In_ ULONG_PTR Length, _In_ ULONG Tag);
VOID KeBugCheckEx(__in ULONG BugCheckCode, __in ULONG_PTR p1, __in ULONG_PTR p2, __in ULONG_PTR p3, __in ULONG_PTR p4);
PVOID KdMapPhysicalMemory64(_In_ PHYSICAL_ADDRESS PhysicalAddress, _In_ ULONG NumberPages, _In_ BOOLEAN FlushCurrentTLB);
VOID KdUnmapVirtualAddress(_In_ PVOID VirtualAddress, _In_ ULONG NumberPages, _In_ BOOLEAN FlushCurrentTLB);
ULONG64 KdReadCycleCounter(__out_opt PULONG64 Frequency);
```

Notes:
- `PoSetHiberRange` — call only from `KdSetHibernateRange`.
- `KdGetPhysicalAddress` — needed by almost all modules (DMA engine programming).
- `KeStallExecutionProcessor`, `KdGetPciDataByOffset`, `KdSetPciDataByOffset` — commonly needed.

---

## Packet-Based Extensibility Module Exports

All exported function pointers are written into the export table passed via `KdInitializeLibrary`.

### `KdInitializeLibrary`

```c
NTSTATUS KdInitializeLibrary(
    __in PKDNET_EXTENSIBILITY_IMPORTS ImportTable,
    __in_opt PCHAR LoaderOptions,
    __inout PDEBUG_DEVICE_DESCRIPTOR Device
);
```

- Validates import/export table versions (`FunctionCount` must match `KDNET_EXT_IMPORTS` / `KDNET_EXT_EXPORTS`).
- Makes a copy of the import table in global memory.
- Writes exported function pointers into the Exports structure.
- Sets `Device->Memory.Length` to the number of bytes required.
- Called **twice** during boot: once by winload (to determine memory), once by KDNET during kernel init.
- This is the ONLY explicit export.

### `KdSetHibernateRange`

```c
VOID KdSetHibernateRange(VOID);
```

Marks module code for proper handling during hibernate/resume. Called before the system hibernates.

### `KdInitializeController`

```c
NTSTATUS KdInitializeController(__in PVOID Adapter);
```

Initializes the hardware. Must wait for PHY link-up before returning. Sets link speed, duplex, and MAC address in KDNET shared data. Called at system init and after waking from low-power states.

### `KdShutdownController`

```c
VOID KdShutdownController(__in PVOID Adapter);
```

Shuts down the hardware. **Critical:** Must wait for all pending transmit packets to actually leave the wire before shutting down transmit. Called at shutdown and during power management (standby, hibernate, sleep, connected standby).

### `KdGetHardwareContextSize`

```c
ULONG KdGetHardwareContextSize(__in PDEBUG_DEVICE_DESCRIPTOR Device);
```

Returns total bytes needed for all module memory: context struct, RX/TX packet buffers, hardware packet descriptors, alignment padding. Called by `KdInitializeLibrary` to set `Device->Memory.Length`.

### `KdGetRxPacket`

```c
NTSTATUS KdGetRxPacket(__in PVOID Adapter, __out PULONG Handle, __out PVOID *Packet, __out PULONG Length);
```

Returns next received (unprocessed) packet with a handle. Returns `STATUS_IO_TIMEOUT` immediately if no packet available — **must not wait**. Top 2 bits of Handle are reserved (`TRANSMIT_HANDLE` and `TRANSMIT_ASYNC` must be clear).

### `KdReleaseRxPacket`

```c
VOID KdReleaseRxPacket(__in PVOID Adapter, ULONG Handle);
```

Releases resources for a packet back to hardware for reuse. Every successful `KdGetRxPacket` will eventually be paired with a `KdReleaseRxPacket`.

### `KdGetTxPacket`

```c
NTSTATUS KdGetTxPacket(__in PVOID Adapter, __out PULONG Handle);
```

Acquires TX hardware resources. Returns `STATUS_IO_TIMEOUT` if no resources available. `TRANSMIT_HANDLE` must be set in the returned handle.

### `KdSendTxPacket`

```c
NTSTATUS KdSendTxPacket(__in PVOID Adapter, ULONG Handle, ULONG Length);
```

Sends the packet out on the wire.
- If `TRANSMIT_ASYNC` is set in Handle: program hardware and return immediately (errors are lost by design — used for dump/network packets).
- If `TRANSMIT_ASYNC` is clear: wait until packet is fully sent; return any error.
- Returns `STATUS_IO_TIMEOUT` if packet cannot be sent within 100ms.

### `KdGetPacketAddress`

```c
PVOID KdGetPacketAddress(__in PVOID Adapter, ULONG Handle);
```

Returns virtual address of first byte of the packet. Address must fall within the module's reserved memory block.

### `KdGetPacketLength`

```c
ULONG KdGetPacketLength(__in PVOID Adapter, ULONG Handle);
```

Returns length in bytes.
- TX packets: maximum writable bytes.
- RX packets: actual received bytes.

---

## Debugging KDNET Extensibility Modules

### Required bcdedit Setup

```cmd
bcdedit -set {current} BootStatusPolicy IgnoreAllFailures
bcdedit -set {current} RecoveryEnabled No
bcdedit -dbgsettings serial debugport:1 baudrate:115200
bcdedit -debug on
bcdedit -bootdebug on
bcdedit -set kerneldebugtype net
bcdedit -set kernelbusparams b.d.f       // bus.device.function (decimal) of target NIC
bcdedit -set kernelhostip N              // host IPv4 as decimal (w*0x01000000 + x*0x010000 + y*0x100 + z)
bcdedit -set kernelport N               // e.g. 50000
bcdedit -set kernelkey 1.2.3.4          // use auto-generated key for production
bcdedit -set kerneldhcp on
```

### Run Debugger on Host (Serial)

```
windbg -d -k com:port=com1,baud=115200
```

### Enabling Debug Break at Winload

After breaking in:
```
x winload!*deb*tra*           // find BdDebugTransitions symbol
ed winload!BdDebugTransitions 1
bu winload!blbdstop
g
```

Then set breakpoints:
```
bu nt!KdInitSystem
bu kdnet!KdInitialize
bu kdstub!KdInitializeLibrary   // or kd_YY_XXXX!KdInitializeLibrary
```

### Test Network Debugging After Verification

```
windbg -d -k net:port=50000,key=1.2.3.4
```

> **Warning:** Setting `BdDebugTransitions = 1` guarantees Windows will not boot. Only use for development/step-through debugging.

---

## Multiple Physical Functions (2PF)

KDNET also supports kernel debugging using multiple Physical Functions (PFs) via PCI config space partitioning.  
Reference: [Debugger 2PF KDNET Miniport Network Driver Support](https://learn.microsoft.com/en-us/windows-hardware/drivers/network/debugger-2pf-kdnet-support)

---

## See Also

- [Setting Up KDNET Network Kernel Debugging Automatically](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/setting-up-a-network-debugging-connection-automatically)
- [Setting Up KDNET Network Kernel Debugging Manually](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/setting-up-a-network-debugging-connection)
