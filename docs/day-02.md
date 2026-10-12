# Day 2 - Interrupts and Hardware I/O

## Topics Learned
- Software interrupts
- Hardware interrupts
- IRQ and PIC
- IVT and IDT
- Keyboard IRQ
- Keyboard scan codes
- I/O ports
- IN and OUT instructions
- CLI and STI
- RET and IRET
- End Of Interrupt (EOI)

## Important Concepts
- INT 0x10 invokes a BIOS video service in our real-mode experiment.
- IRQ 1 is traditionally associated with the PC keyboard.
- Port 0x60 is the traditional keyboard data port.
- A scan code is not the same as an ASCII character.

## Current Progress
Studied the keyboard interrupt mechanism and handler design.

A custom keyboard interrupt handler is still experimental and has not yet been verified as working.

## Next Step
Build and test a reliable keyboard-input experiment.
