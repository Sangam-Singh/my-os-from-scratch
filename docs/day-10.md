# Day 10 – Keyboard Scan Code Parser

## Objective
Build a basic keyboard scan-code parser that processes
raw scan codes received through the IRQ1 interrupt handler.

## Architecture

Keyboard → IRQ1 → Circular Buffer → Main Loop
         → Scan Code Parser → Key Event Output

## Implementation

### 1. IRQ1 Handler
- Installed a custom INT 09h handler.
- Read keyboard scan codes from port 0x60.
- Stored raw scan codes in a circular buffer.
- Sent EOI to the Master PIC.
- Returned using IRET.

### 2. Circular Buffer
- 16 buffer slots.
- 15 usable slots.
- Separate HEAD and TAIL pointers.
- Main loop consumes buffered scan codes.

### 3. Make and Break Codes
- Make code represents a key press.
- Break code represents a key release.
- Bit 7 identifies release codes.
- Bit 7 is removed to obtain the base scan code.

### 4. Extended Scan Codes
- Detected the 0xE0 prefix.
- Maintained extended-prefix state.
- Recognized selected arrow keys.
- Handled repeated E0 prefixes safely.

### 5. Supported Keys

| Key | Make Code | Break Code |
|-----|-----------|------------|
| A | 0x1E | 0x9E |
| B | 0x30 | 0xB0 |
| Up | E0 48 | E0 C8 |
| Down | E0 50 | E0 D0 |
| Left | E0 4B | E0 CB |
| Right | E0 4D | E0 CD |

## Output Format

| Output | Meaning |
|--------|---------|
| A+ | A pressed |
| A- | A released |
| B+ | B pressed |
| B- | B released |
| U+ / U- | Up pressed / released |
| D+ / D- | Down pressed / released |
| L+ / L- | Left pressed / released |
| R+ / R- | Right pressed / released |

## Testing

- Assembled successfully using NASM.
- Boot sector size: 512 bytes.
- Tested in QEMU.
- Verified all 12 press/release events for six keys.

## Limitations

- Supports only selected keys.
- Assumes PS/2 Set 1 scan codes.
- Does not implement a complete keyboard mapping.
- Does not fully parse special multi-byte sequences
  such as Pause and Print Screen.
- Does not chain the original BIOS INT 09h handler.
- BIOS keyboard buffer maintenance is therefore not guaranteed.
- This is an experimental real-mode keyboard parser,
  not a production-ready keyboard driver.

## Files

- boot/day10_keyboard_parser.asm
- docs/day-10.md

## Concepts Learned

- IRQ-driven keyboard input
- Circular buffer integration
- Scan-code make and break codes
- Extended scan-code prefixes
- Keyboard event parsing
- Interrupt-driven input architecture

