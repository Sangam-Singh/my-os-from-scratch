# Day 9: Direct Hardware Keyboard Driver using IRQ1

## Objective

Move from BIOS keyboard polling to direct hardware interrupt-driven keyboard input using IRQ1 in 16-bit real mode.

## Concepts Learned

- Hardware interrupts and IRQ1.
- Master Programmable Interrupt Controller (PIC).
- Interrupt Vector Table (IVT).
- Interrupt vector 0x09 for IRQ1 in BIOS real mode.
- Keyboard controller data port 0x60.
- PIC interrupt mask register at port 0x21.
- End Of Interrupt (EOI) command at port 0x20.
- Circular buffer implementation.
- Register preservation using PUSHA and POPA.
- Interrupt return using IRET.

## Experiment 1: IRQ1 Keyboard Handler

File: `boot/day9_irq1_test.asm`

- Installed a custom handler at interrupt vector 0x09.
- Unmasked IRQ1 on the Master PIC.
- Read keyboard scan codes from port 0x60.
- Stored the latest scan code in memory.
- Sent EOI to the Master PIC.
- Displayed scan codes from the main loop.

### Testing

Successfully tested in QEMU.

Verified:
- Keyboard press scan codes.
- Keyboard release scan codes.
- Interrupt-driven input without continuous keyboard polling.

## Experiment 2: IRQ1 Circular Buffer

File: `boot/day9_irq1_ring_buffer.asm`

- Created a 16-slot circular buffer.
- Used HEAD and TAIL indexes.
- Reserved one slot to distinguish full and empty states.
- Implemented circular index movement.
- Prevented new entries from overwriting unread entries.
- Processed buffered scan codes in the main loop.

### Testing

Successfully tested in QEMU.

Verified:
- A, B and C key press and release events.
- Correct scan-code ordering.
- Multiple keyboard events.
- Circular-buffer operation.

Buffer capacity: 15 usable entries.

## Experiment 3: IRQ1 Buffer Overflow

File: `boot/day9_irq1_overflow.asm`

Implemented an overflow test by temporarily delaying the main loop while keyboard interrupts continued to arrive.

### Implementation

- Collected keyboard scan codes during a five-second period.
- Continued processing IRQ1 interrupts during collection.
- Stored incoming scan codes in the circular buffer.
- Dropped new events when the buffer was full.
- Counted dropped events.
- Masked IRQ1 after the collection period.
- Displayed buffered scan codes and the dropped-event count.

### Testing

Successfully tested in QEMU.

Observed:
- Multiple buffered scan codes.
- Dropped event counter: `0x25` (37 decimal).
- Existing unread entries were preserved when the buffer became full.

## Important Technical Notes

- IRQ1 normally maps to interrupt vector 0x09 in BIOS real mode.
- The Master PIC interrupt mask register is accessed through port 0x21.
- The keyboard controller data port is 0x60.
- The Master PIC receives EOI through port 0x20.
- The custom handler replaces the original BIOS INT 09h handler in these experiments.
- BIOS keyboard-buffer functionality is not maintained by these experiments.
- These experiments are limited to 16-bit real mode.

## Files Created

- `boot/day9_starting_backup.asm`
- `boot/day9_irq1_test.asm`
- `boot/day9_irq1_ring_buffer.asm`
- `boot/day9_irq1_overflow.asm`

## Limitations and Future Improvements

- Add scan-code translation.
- Add modifier-key tracking.
- Preserve or chain the original BIOS interrupt handler where appropriate.
- Integrate the keyboard driver into the developing kernel.
- Move toward protected-mode interrupt handling.

## Conclusion

Day 9 successfully introduced direct hardware keyboard interrupt handling.

The project progressed from polling-based input to IRQ1-based input, implemented a circular buffer, and tested buffer overflow protection.

This provides an important foundation for building an interrupt-driven keyboard subsystem in the operating system.
