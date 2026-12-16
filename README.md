
# My OS From Scratch 🚀

A 90-day journey to build an operating system from scratch.

## Goal
Understand computer architecture, build a bootloader, develop a kernel,
and gradually implement the core components of an operating system.

## Environment
- OS: Pop!_OS Linux
- Architecture: x86_64
- Assembly: NASM
- Emulator: QEMU
- Compiler: GCC
- Languages: x86 Assembly and C

## Progress

### Day 1
- Learned BIOS, UEFI, and the boot process.
- Studied CPU registers, memory addressing, and the stack.
- Created and successfully booted a 512-byte BIOS boot sector.
- Displayed S in QEMU.

### Day 2
- Studied software and hardware interrupts.
- Learned about IRQ, PIC, IVT, and IDT.
- Explored keyboard scan codes and I/O ports.
- Learned IN, OUT, CLI, STI, and IRET.
- Studied keyboard interrupt handler design.

### Day 3
- Implemented BIOS keyboard input using INT 16h.
- Displayed keyboard input using INT 10h.
- Read raw keyboard scan codes using ports 0x60 and 0x64.
- Displayed scan codes in hexadecimal.
- Detected key press and release events.
- Saved separate experiments in the boot directory.

### Day 4
- Studied keyboard make codes and break codes.
- Implemented scan-code-to-character mapping.
- Implemented basic key-release handling.
- Experimented with extended scan-code prefixes.
- Detected all four arrow keys in QEMU.
- Saved individual experiments in the boot directory.

## Roadmap
- [x] Basic BIOS boot sector
- [x] Boot using QEMU
- [x] CPU and memory fundamentals
- [x] Interrupt fundamentals
- [x] Basic BIOS keyboard input experiment
- [ ] Direct hardware keyboard driver
- [ ] Enter protected mode and 64-bit mode
- [ ] Build a kernel
- [ ] Memory management
- [ ] Timer and interrupt handling
- [ ] Process scheduling
- [ ] Filesystem
- [ ] Shell and user programs

## Current Status
Early development: working boot-sector experiment and foundational OS studies.

This project documents both implementation and learning.
