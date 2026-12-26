# Day 13 — Extended Keyboard Handling

## Goal
Extend keyboard handling to support Right Ctrl and Right Alt using
extended PS/2 scan codes.

## Concepts Learned

- Extended scan-code prefix: 0xE0
- Right Ctrl make code: E0 1D
- Right Ctrl break code: E0 9D
- Right Alt make code: E0 38
- Right Alt break code: E0 B8
- Extended scan-code parsing.
- Modifier-state bitmap management.
- Make and break event detection.

## Implementation

The driver uses an extended-prefix flag to remember when an E0
prefix is received.

It tracks six physical modifier keys:

| Bit | Key |
|---|---|
| 0 | Left Shift |
| 1 | Right Shift |
| 2 | Left Ctrl |
| 3 | Left Alt |
| 4 | Right Ctrl |
| 5 | Right Alt |

The program:
1. Receives scan codes through IRQ1.
2. Stores scan codes in a circular buffer.
3. Detects the E0 extended prefix.
4. Processes extended and normal scan codes separately.
5. Tracks modifier key presses and releases.
6. Detects modifier combinations with A.

## Tests Performed

- Left Shift + A
- Right Shift + A
- Left Ctrl + A
- Right Ctrl + A
- Left Alt + A
- Right Alt + A
- Left Ctrl + Right Ctrl + A

All listed tests passed in QEMU after fixing Left Ctrl detection.

## Boot Sector

Successfully assembled a 512-byte boot sector.

## Limitations

- Combination detection currently uses the A key.
- Extended arrow keys and other extended keys are not implemented.
- The custom IRQ1 handler does not chain to the original BIOS handler.
- This remains an educational keyboard-driver experiment.

## Result

Successfully implemented basic extended scan-code handling and
tracking of Left/Right Ctrl and Left/Right Alt.
