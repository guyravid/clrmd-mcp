# Customizing Debugger Output Using DML

Source: https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/customizing-debugger-output-using-dml  
Last fetched: 2026-03-10

---

## Overview

DML (Debugger Markup Language) provides a mechanism for enhancing output from the debugger and extensions. Similar to HTML, it allows output to include display directives and extra non-display information via tags.

- Available in **Windows 10 and later**.
- WinDbg supports all DML behavior: colors, font styles, links.
- Console debuggers (ntsd, cdb, kd) only support **color attributes** (when running in a true console with color mode enabled).
- Debuggers with redirected I/O do not display any colors.

DML is **not** full HTML. It is simple, has only a handful of tags, and is designed so plain text can be trivially derived by stripping tags.

---

## Special Characters

| Character | Escaped Form |
|-----------|-------------|
| `&` | `&amp;` |
| `<` | `&lt;` |
| `>` | `&gt;` |
| `"` | `&quot;` |

DML text may also include C-style formatting characters: `\b`, `\t`, `\r`, `\n`.

---

## DML Tag Reference

### `<link>`

```
<link [name="text"] [cmd="debugger_command"] [alt="Hover text"] [section="name"]>link text</link>
```

Displays link text as a clickable link. When clicked, the `cmd` is executed. The `section` argument supports same-page navigation (like HTML `#anchor`).

**Example:**
```
<link cmd="!dml_proc">Display process information with DML rendering.</link>
<link cmd="lmD" alt="Run list modules command">LmD</link>
```

---

### `<altlink>`

```
<altlink [name="text"] [cmd="debugger_command"] [section="name"]>alt link text</altlink>
```

Provides **right-click** behavior. Normally paired with `<link>` to support both left- and right-click actions.

**Example:**
```
<link cmd="u MyProgram!memcpy">
<altlink name="Set Breakpoint (bp)" cmd="bp MyProgram!memcpy" />
u MyProgram!memcpy
</link>
```

---

### `<exec>`

```
<exec cmd="debugger_command">descriptive text</exec>
```

Similar to `<link>`, but in the command browser window the command runs **without replacing** the current output — useful for menus.

**Example:**
```
<exec cmd="!dml_proc">Display process information with DML rendering.</exec>
```

---

### `<b>`, `<i>`, `<u>`

```
<b>bold text</b>
<i>italicized text</i>
<u>underlined text</u>
<b><u><i>bold, underlined, italicized</i></u></b>
```

---

### `<col>`

```
<col fg="name" bg="name">text</col>
```

Request foreground/background colors by **name** (not absolute values).

#### Foreground/Background Element Tags

| Setting | Description |
|---------|-------------|
| `wfg` / `wbg` | Default window foreground/background |
| `clfg` / `clbg` | Current line foreground/background |
| `empfg` / `empbg` | Emphasized (light blue default) |
| `subfg` / `subbg` | Subdued (inactive caption colors) |
| `normfg` / `normbg` | Normal |
| `warnfg` / `warnbg` | Warning |
| `errfg` / `errbg` | Error |
| `verbfg` / `verbbg` | Verbose |

#### Source Code Single Element Tags

| Tag | Description |
|-----|-------------|
| `srcnum` | Numeric constant |
| `srcchar` | Character constant |
| `srcstr` | String constant |
| `srcid` | Identifier |
| `srckw` | Keyword |
| `srcpair` | Brace or matching symbol pair |
| `srccmnt` | Comment |
| `srcdrct` | Directive |
| `srcspid` | Special identifier |
| `srcannot` | Annotation |
| `changed` | Changed data (red default, e.g. changed registers) |

---

## DML Additions to the dbgeng Interface

### Output Control Flag

```c
#define DEBUG_OUTCTL_DML               0x00000020
#define DEBUG_OUTCTL_AMBIENT_DML       0xfffffffe
#define DEBUG_OUTCTL_AMBIENT_TEXT      0xffffffff
#define DEBUG_OUTCTL_AMBIENT           DEBUG_OUTCTL_AMBIENT_TEXT
```

Use `DEBUG_OUTCTL_DML` with the following methods to signal DML content:

- `IDebugControl4::ControlledOutput`
- `IDebugControl4::ControlledOutputVaList`
- `IDebugControl4::ControlledOutputWide`
- `IDebugControl4::ControlledOutputVaListWide`

### %Y Format Specifier

All output routines support `%[h|w]Y{t}` — a string pointer argument indicating plain text to be converted to DML during output:

| Specifier | Behavior |
|-----------|----------|
| `%Y{t}` | Quoted string; converts to DML if output format is DML |
| `%Y{T}` | Quoted string; always converts to DML |
| `%Y{s}` | Unquoted string; converts to DML if output format is DML |
| `%Y{S}` | Unquoted string; always converts to DML |
| `%Y{as}` | ULONG64; padding for high 32-bit portion of pointer |
| `%Y{ps}` | ULONG64; extra space for debugger formatted pointer fields |
| `%Y{l}` | ULONG64; address as source line information |

**Example output:**
```
DML/NORMAL Y{t}: "Hello <World>"
TEXT/NORMAL Y{T}: "Hello &lt;World&gt;"
DML/NORMAL Y{l}: [d:\th\minkernel\kernelbase\debug.c @ 443]
```

### DML From a Debuggee

Output from `OutputDebugString` can include the `<?dml?>` marker to indicate that the remaining text in that output string should be treated as DML:

```cpp
OutputDebugString("Plain text\n<?dml?>This is <col fg=\"emphfg\">DML</col> text\n");
```

### IDebugOutputCallbacks2

Extension of `IDebugOutputCallbacks` that allows clients to receive full DML content.

- `GetInterestMask` — describes which notifications the callback wants:
  - `DEBUG_OUTCBI_TEXT` (0x00000002) — plain text
  - `DEBUG_OUTCBI_DML` (0x00000004) — DML content
  - `DEBUG_OUTCBI_EXPLICIT_FLUSH` (0x00000001) — explicit flush notification
  - `DEBUG_OUTCBI_ANY_FORMAT` (0x00000006)

- `Output2` — all notifications come through here:
  - `DEBUG_OUTCB_TEXT` — plain text output
  - `DEBUG_OUTCB_DML` — DML content output
  - `DEBUG_OUTCB_EXPLICIT_FLUSH` — flush-only notification

### Automatic Conversion

The dbgeng engine automatically converts between plain text and DML as needed for each output client.

---

## See Also

- [Using Debugger Markup Language](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/debugger-markup-language-commands)
