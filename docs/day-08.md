# Day 8: BIOS Keyboard Services and Keyboard Buffer

## Objective

Understand how BIOS handles keyboard input, how keyboard data is stored in the BIOS Data Area (BDA), and how the BIOS keyboard buffer works internally.

## Environment

- OS: Pop!_OS Linux
- Architecture: x86_64
- Assembler: NASM
- Emulator: QEMU
- Language: x86 Assembly (16-bit real mode)

## Experiments Completed

### Experiment 1: BIOS Keyboard Input

- Used BIOS interrupt `INT 16h`.
- Used function `AH=00h` to wait for keyboard input.
- Displayed the received character using `INT 10h`.

### Experiment 2: ASCII and Scan Codes

- Read keyboard input using `INT 16h, AH=00h`.
- Observed:
  - AL contains the ASCII character.
  - AH contains the keyboard scan code.
- Displayed both values in hexadecimal.

### Experiment 3: Keyboard Buffer Status

- Used `INT 16h, AH=01h`.
- Checked whether a key was available without consuming it.
- Understood the Zero Flag (ZF):
  - ZF = 1: No key available.
  - ZF = 0: Key available.

### Experiment 4: Keyboard Peek Test

- Checked the same key multiple times using `AH=01h`.
- Consumed the key using `AH=00h`.
- Verified that peeking does not remove the key from the buffer.

### Experiment 5: Keyboard Modifier Flags

- Used `INT 16h, AH=02h`.
- Read the keyboard shift-status byte from AL.
- Explored Shift, Ctrl, Alt and lock-key status bits.

### Experiment 6: BIOS Data Area Keyboard Pointers

- Accessed the BIOS Data Area using segment `0x0040`.
- Read:
  - HEAD pointer at offset `0x001A`.
  - TAIL pointer at offset `0x001C`.
- Observed pointer changes during keyboard input.

### Experiment 7: BDA Keyboard Data

- Examined the keyboard buffer entry using the HEAD pointer.
- Observed the stored ASCII and scan-code information.
- Understood how BIOS stores keyboard entries.

### Experiment 8: BDA Pointer Movement

- Displayed HEAD and TAIL pointers.
- Consumed keyboard input using `INT 16h, AH=00h`.
- Observed pointer movement when keys were received and consumed.

### Experiment 9: Keyboard Buffer Filling

- Used `INT 16h, AH=01h` to inspect keyboard availability without consuming input.
- Observed TAIL advancing while HEAD remained unchanged.
- Understood the producer-consumer behavior of the keyboard buffer.

### Experiment 10: Circular Buffer Wraparound

- Observed HEAD and TAIL pointer movement.
- Continued keyboard input until pointers wrapped around.
- Observed the wraparound boundary at offset `0x003E`.
- Understood how the circular buffer reuses earlier positions.

### Experiment 11: Keyboard Buffer Full Test

- Generated multiple keyboard inputs without consuming them.
- Inspected the BDA pointers.
- Observed:
  - HEAD = `0x001E`
  - TAIL = `0x003C`
- Observed that additional input did not advance TAIL during the test.

### Experiment 12: Keyboard Buffer Overflow

- Generated multiple keyboard inputs during a fixed waiting period.
- Read the queued keyboard entries afterward.
- Observed 15 retained keystrokes in QEMU.
- Understood that additional keystrokes may be discarded when the buffer is full.

## Important BIOS Interrupts

| Interrupt | Function | Purpose |
|---|---|---|
| INT 16h | AH=00h | Wait for and consume a key |
| INT 16h | AH=01h | Check keyboard availability |
| INT 16h | AH=02h | Read keyboard shift flags |
| INT 10h | AH=0Eh | Display a character |
| INT 1Ah | AH=00h | Read BIOS timer ticks |

## BIOS Data Area (BDA)

The BIOS Data Area begins at physical address `0x400`.day-01.md  day-02.md  day-03.md  day-04.md  day-05.md  day-06.md  day-07.md


Important keyboard-related locations:

| Address | Purpose |
|---|---|
| 0040:001A | Keyboard buffer HEAD pointer |
| 0040:001C | Keyboard buffer TAIL pointer |
| 0040:001E | Beginning of keyboard buffer |
| 0040:003E | Buffer end boundary |

### Keyboard Buffer Structure

- The standard BIOS keyboard buffer occupies 32 bytes.
- Each entry occupies 2 bytes.
- It contains 16 slots.
- Normally, only 15 entries are usable.
- One slot is reserved to distinguish full and empty conditions.

### HEAD and TAIL

- HEAD points to the next keyboard entry to be consumed.
- TAIL points to the next available insertion position.
- When HEAD equals TAIL, the buffer is empty.
- When advancing TAIL would make it equal HEAD, the buffer is full.
- The pointers wrap around to the beginning of the buffer.

## Important Concepts Learned

1. BIOS keyboard services.
2. ASCII and scan-code representation.
3. Keyboard status checking.
4. Keyboard modifier flags.
5. BIOS Data Area.
6. Circular buffer implementation.
7. Producer-consumer mechanism.
8. Keyboard buffer capacity.
9. Buffer overflow and dropped input.
10. BIOS timer services.

## Project Files

Experiments created during Day 8:

- `boot/day8_bios_keyboard_buffer.asm`
- `boot/day8_keyboard_buffer_status.asm`
- `boot/day8_keyboard_peek_test.asm`
- `boot/day8_bios_keyboard_flags.asm`
- `boot/day8_bda_keyboard_buffer.asm`
- `boot/day8_bda_key_data.asm`
- `boot/day8_bda_pointer_movement.asm`
- `boot/day8_bda_buffer_fill.asm`
- `boot/day8_bda_buffer_wraparound.asm`
- `boot/day8_bda_buffer_full.asm`
- `boot/day8_bda_buffer_overflow.asm`
- `boot/day8_starting_backup.asm`

## Day 8 Conclusion

Successfully explored BIOS keyboard services and the internal keyboard buffer maintained in the BIOS Data Area.

Studied keyboard input, pointer movement, circular-buffer behavior, buffer capacity, and overflow through practical assembly experiments in QEMU.

**Next Goal: Day 9 — Moving Towards Direct Hardware Keyboard Interrupt Handling (IRQ1).**
