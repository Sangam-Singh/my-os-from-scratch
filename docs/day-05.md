
# Day 5 – Keyboard Event Handling and State Management

## Objective
Understand how an operating system processes keyboard events, tracks key states, and checks individual key states using bitwise instructions.

## 1. Keyboard Event Handling

A keyboard generates two important types of scan codes:

- Make code: Generated when a key is pressed.
- Break code: Generated when a key is released.

We distinguish them using the highest bit:

```asm
test al, 0x80
jnz key_release
```

If bit 7 is set, the code represents a release event.

## 2. Keyboard Lookup Table

A lookup table maps scan codes to characters.

Example:

```asm
key_table:
    db 0x1E, 'A', 'a'
    db 0x30, 'B', 'b'
    db 0x2E, 'C', 'c'
```

Each entry contains:
- Scan code
- Press character
- Release character

## 3. Keyboard State Tracking

We used one byte to track three keys.

| Bit | Key | Meaning |
|---|---|---|
| Bit 0 | A | Pressed or released |
| Bit 1 | B | Pressed or released |
| Bit 2 | C | Pressed or released |

Example:

```asm
or byte [key_state], 00000001b
```

Sets the A bit.

```asm
and byte [key_state], 11111110b
```

Clears the A bit.

## 4. Displaying Keyboard State

We displayed the current state in hexadecimal.

Examples:

| State | Meaning |
|---|---|
| 00 | No keys pressed |
| 01 | A pressed |
| 02 | B pressed |
| 03 | A and B pressed |
| 04 | C pressed |
| 06 | B and C pressed |

## 5. TEST Instruction

The TEST instruction performs a bitwise AND operation and updates CPU flags without modifying the original operand.

Example:

```asm
test byte [key_state], 00000001b
jz a_not_pressed
```

- If A's bit is zero, the Zero Flag (ZF) becomes 1.
- If A's bit is one, ZF becomes 0.
- JZ jumps when ZF is 1.

## 6. A Key State Display

We implemented a routine that displays:

- A:1 – A is pressed.
- A:0 – A is released.

This verified that the OS could check an individual key's state independently of other tracked keys.

## 7. Tools Used

- NASM assembler
- QEMU emulator
- x86 assembly
- BIOS teletype output (INT 10h)
- Keyboard controller ports 0x60 and 0x64

## 8. Day 5 Achievements

- Implemented keyboard press and release event handling.
- Created a scan-code lookup table.
- Tracked multiple key states using bit masks.
- Displayed keyboard state in hexadecimal.
- Used TEST and conditional jumps to check key states.
- Tested the implementation in QEMU.

## 9. Current Limitations

This is still a polling-based keyboard experiment, not a complete keyboard driver.

- Extended E0 scan-code handling is not implemented.
- Modifier keys are not yet tracked.
- Interrupt-driven keyboard handling is not implemented.
- No keyboard event queue is implemented.

## Conclusion

Day 5 introduced structured keyboard event handling and state management. These concepts provide a foundation for building more advanced keyboard drivers and input systems.
