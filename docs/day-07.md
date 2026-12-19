
# Day 7: Interrupts, IVT, PIC and ISR

## Objective
Understand real-mode interrupt architecture and prepare for hardware-driven keyboard input.

## Topics Learned
- Polling vs interrupt-driven input
- IRQ and IRQ1
- Programmable Interrupt Controller (PIC)
- Interrupt Service Routine (ISR)
- Interrupt Vector Table (IVT)
- CLI and STI
- IRET
- Nested interrupts

## Experiment 1: IVT Inspection
File: boot/day7_interrupt_vector_test.asm

- Read the INT 09h IVT entry.
- Extracted the offset and segment.
- Displayed both values in hexadecimal.

IVT location:
- Starts at physical address 0x00000.
- Contains 256 entries.
- Each entry occupies 4 bytes.
- Total size: 1024 bytes (1 KB).

INT 09h entry address:
9 * 4 = 36 = 0x24.

## Experiment 2: PIC Mask Register
File: boot/day7_pic_mask_test.asm

- Read the Master PIC mask register through port 0x21.
- Observed the value 0xB8.
- Converted it to binary: 10111000.
- Verified that IRQ1 (bit 1) was unmasked.

Note: The observed mask value depends on the emulator and its configuration.

## Experiment 3: Custom Software ISR
File: boot/day7_isr_test.asm

- Installed a custom handler at interrupt vector 0x60.
- Triggered it using INT 60h.
- Executed the custom ISR.
- Returned using IRET.
- Verified successful execution in QEMU.

## Important Instructions
- CLI: Disable maskable interrupts.
- STI: Enable maskable interrupts.
- IRET: Return from an interrupt handler.
- RET: Return from a normal procedure.

## Important Hardware Concepts
- 8042: Traditional keyboard controller interface.
- IRQ1: Traditional keyboard hardware interrupt line.
- PIC: Manages hardware interrupt requests.
- ISR: Contains the code that handles an interrupt.

## Testing
All three experiments assembled successfully.
All generated boot binaries were 512 bytes.
All three experiments were tested successfully in QEMU.

## Current Limitations
- No complete custom hardware IRQ1 handler yet.
- No custom PIC remapping.
- No protected-mode interrupt handling.
- Keyboard input still uses polling in the main bootloader.

## Next Steps
- Understand BIOS interrupt handling more deeply.
- Study PIC initialization and IRQ handling.
- Prepare a safe hardware IRQ1 experiment.
- Progress toward an interrupt-driven keyboard driver.
