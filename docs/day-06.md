# Day 6 – Keyboard Modifiers and Key Combinations

## Objective

Learn how to track keyboard modifier keys and detect combinations of keys using x86 Assembly.

## Topics Learned

1. Left Shift and Right Shift scan codes.
2. Ctrl and Alt scan codes.
3. Key press and release detection.
4. Modifier state management using bit flags.
5. Bitwise OR and AND instructions.
6. Detecting multiple keys pressed simultaneously.
7. Detecting Shift+A, Ctrl+A, and Alt+A combinations.
8. Optimizing assembly code to fit within a 512-byte BIOS boot sector.

## Modifier Scan Codes (Set 1)

| Key | Press | Release |
|---|---|---|
| Left Shift | 0x2A | 0xAA |
| Right Shift | 0x36 | 0xB6 |
| Left Ctrl | 0x1D | 0x9D |
| Left Alt | 0x38 | 0xB8 |

## Modifier State

A single byte named `modifier_state` stores the modifier states.

| Bit | Modifier |
|---|---|
| Bit 0 | Left Shift |
| Bit 1 | Right Shift |
| Bit 2 | Ctrl |
| Bit 3 | Alt |

Examples:

- `0x00`: No modifier pressed.
- `0x01`: Left Shift pressed.
- `0x02`: Right Shift pressed.
- `0x03`: Both Shift keys pressed.
- `0x04`: Ctrl pressed.
- `0x08`: Alt pressed.

## Key Combination Detection

The OS detects these combinations:

- Shift+A
- Ctrl+A
- Alt+A

A separate combination-status byte uses:

| Bit | Combination |
|---|---|
| Bit 0 | Shift+A |
| Bit 1 | Ctrl+A |
| Bit 2 | Alt+A |

For example, `C[07]` means all three combinations are active.

## Code Concepts

- `OR`: Sets a particular modifier bit.
- `AND`: Clears a particular modifier bit.
- `TEST`: Checks whether a key or modifier is active.
- `JZ`: Branches when the tested condition is zero.
- `NOT`: Inverts a mask to clear a selected bit.

## Testing

Successfully tested in QEMU:

- Left Shift and Right Shift tracking.
- Ctrl and Alt tracking.
- A/B/C key-state tracking.
- Shift+A detection.
- Ctrl+A detection.
- Alt+A detection.
- Multiple modifier combinations.
- Boot-sector binary size of 512 bytes.

## Important Limitation

The current implementation handles Left Ctrl and Left Alt. Extended Right Ctrl and Right Alt scan codes are not implemented yet.

This is a BIOS real-mode keyboard polling experiment, not yet a complete keyboard driver.

## Day 6 Outcome

Successfully implemented keyboard modifier tracking and multiple key-combination detection within a 512-byte BIOS boot sector.

**Project:** My OS From Scratch  
**Platform:** x86_64 machine running BIOS real-mode experiments  
**Assembler:** NASM  
**Emulator:** QEMU
