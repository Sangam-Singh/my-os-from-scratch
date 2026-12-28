# Day 15 — Basic Keyboard Driver

## Objective
Convert raw keyboard scan codes into readable ASCII characters.

## Concepts Learned
- Scan-code to ASCII translation
- US QWERTY keyboard layout
- Shift modifier handling
- Make and break codes
- Keyboard input buffering
- Extended scan-code filtering

## Features Implemented
- Alphabet translation (a–z).
- Uppercase letters using Shift.
- Number keys (0–9).
- Shifted number symbols (!@#$%^&*()).
- Space key.
- Enter key.
- Backspace key.
- Filtering of key-release events.
- Filtering of E0-prefixed extended keys.

## Implementation
- Used IRQ1 to receive keyboard scan codes.
- Stored input in a ring buffer.
- Processed scan codes outside the interrupt handler.
- Translated scan codes through lookup tables.
- Used separate normal and Shift mapping tables.

## Testing
- NASM assembly successful.
- Boot sector verified at 512 bytes.
- QEMU testing successful.
- Alphabet mapping verified.
- Shift and number-symbol mapping verified.
- Space, Enter and Backspace tested.

## Outcome
Successfully built a basic keyboard input driver that converts supported keyboard scan codes into readable characters.

## Limitations
- Supports a limited US QWERTY layout.
- Does not yet implement Caps Lock.
- Does not implement a complete keyboard driver or full extended-key support.

