# Day 12 — Modifier Keys and Keyboard Combinations

## Goal
Track modifier keys and detect combinations such as Shift+A, Ctrl+A and Alt+A.

## Concepts Learned
- Left Shift make code: 0x2A
- Right Shift make code: 0x36
- Left Ctrl make code: 0x1D
- Left Alt make code: 0x38
- Make codes indicate key presses.
- Break codes indicate key releases.
- Bitwise OR sets modifier-state bits.
- Bitwise NOT and AND clear modifier-state bits.

## Implementation

The `modifiers` byte tracks four physical keys:

| Bit | Key |
|---|---|
| 0 | Left Shift |
| 1 | Right Shift |
| 2 | Left Ctrl |
| 3 | Left Alt |

The program:
1. Receives keyboard scan codes through IRQ1.
2. Stores scan codes in a ring buffer.
3. Processes make and break codes.
4. Updates the modifier-state bitmap.
5. Detects combinations when A is pressed.
6. Displays the detected combination.

## Tests Performed

- Normal A press.
- Left Shift + A.
- Right Shift + A.
- Ctrl + A.
- Alt + A.
- Shift + Ctrl + A.

All listed tests passed in QEMU.

## Limitations
- Right Ctrl and Right Alt are not implemented.
- Only the A key is used for combination detection.
- Extended scan-code handling is not implemented.
- The custom IRQ1 handler does not chain to the original BIOS handler.
- This is an educational boot-sector experiment, not a complete keyboard driver.

## Result

Successfully implemented modifier-state tracking and basic keyboard-combination detection in a 512-byte boot sector.
