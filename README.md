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

## Day 5 – Keyboard Event Handling and State Management
- Implemented keyboard press and release event handling.
- Created a scan-code lookup table.
- Tracked multiple key states using bitwise operations.
- Displayed keyboard state in hexadecimal.
- Used the TEST instruction and Zero Flag to check individual key states.
- Verified keyboard state changes in QEMU.

**Status:** Completed

## Day 6: Keyboard Modifiers and Key Combinations

### Completed Topics
- Tracked Left Shift and Right Shift keys.
- Tracked Ctrl and Alt keys.
- Implemented modifier state management using bit flags.
- Implemented key press and release detection.
- Detected Shift+A combination.
- Detected Ctrl+A combination.
- Detected Alt+A combination.
- Implemented compact combination-status bitmask.
- Optimized assembly code to fit the 512-byte BIOS boot sector.

### Concepts Learned
- Keyboard scan codes (Set 1).
- Bitwise OR, AND, NOT and TEST instructions.
- Modifier state tracking.
- Simultaneous key detection.
- BIOS keyboard polling.
- Boot-sector size constraints.

### Testing
- Successfully tested modifier keys in QEMU.
- Verified Shift+A, Ctrl+A and Alt+A.
- Verified multiple simultaneous combinations.
- Confirmed 512-byte boot-sector binary.

## Day 7: Interrupts, IVT, PIC and ISR

### Completed
- Studied polling vs interrupt-driven input.
- Learned IRQ, IRQ1, PIC and ISR.
- Inspected the BIOS Interrupt Vector Table.
- Read the Master PIC interrupt mask register.
- Created and tested a custom software ISR using INT 60h.
- Practiced CLI, STI and IRET.
- Learned about nested interrupts.

### Experiments
- IVT inspection
- PIC mask register inspection
- Custom software interrupt handler

## Day 8: BIOS Keyboard Buffer and BDA

### Completed
- Explored BIOS keyboard services using INT 16h.
- Used AH=00h to read keyboard input.
- Used AH=01h to check keyboard input without consuming it.
- Used AH=02h to inspect keyboard modifier flags.
- Explored the BIOS Data Area (BDA).
- Inspected keyboard buffer HEAD and TAIL pointers.
- Read keyboard data directly from the BDA buffer.
- Observed pointer movement and buffer wraparound.
- Tested buffer-full and overflow behavior in QEMU.
- Observed 15 retained key entries in the QEMU buffer experiment.

### Concepts Learned
- BIOS keyboard services.
- BDA segment 0x40.
- Keyboard buffer pointers at offsets 0x1A and 0x1C.
- Keyboard buffer area from 0x1E to 0x3E.
- Circular buffer behavior.
- Empty and full buffer conditions.
- Difference between peeking at and consuming keyboard input.

### Experiments
- BIOS keyboard input and status checks
- Keyboard peek test
- BIOS keyboard flags
- BDA keyboard buffer inspection
- HEAD and TAIL pointer movement
- Buffer fill, wraparound, full and overflow tests

## Day 9: Direct Hardware Keyboard Driver using IRQ1

### Completed
- Installed a custom IRQ1 handler at interrupt vector 0x09.
- Unmasked IRQ1 using the Master PIC.
- Read keyboard scan codes directly from port 0x60.
- Sent End Of Interrupt (EOI) to the Master PIC.
- Implemented interrupt-driven keyboard input without continuous polling.
- Created a circular keyboard buffer with 16 slots and 15 usable entries.
- Implemented HEAD and TAIL pointer management.
- Preserved scan-code order while processing buffered events.
- Implemented buffer-full protection.
- Counted dropped events during an overflow experiment.

### Concepts Learned
- IRQ1 hardware interrupt handling.
- PIC interrupt masking and EOI.
- Custom interrupt service routines.
- Register preservation using PUSHA and POPA.
- Interrupt return using IRET.
- Circular buffer implementation.
- Keyboard event buffering and overflow handling.

### Experiments
- Basic IRQ1 keyboard interrupt handler
- IRQ1 circular buffer
- IRQ1 buffer overflow test

### Testing
- Successfully tested all three experiments in QEMU.
- Verified key press and release scan codes.
- Verified circular-buffer ordering.
- Observed dropped-event count of 0x25 (37 decimal) during the overflow test.

**Status:** Completed at the experimental level. Kernel integration and a more complete keyboard driver remain future work.

### Day 10 – Keyboard Scan Code Parser
- Connected IRQ1 keyboard input to the circular buffer.
- Implemented make and break code detection.
- Added 0xE0 extended-prefix handling.
- Recognized A, B and all four arrow keys.
- Tested 12 press/release events in QEMU.
- Created `boot/day10_keyboard_parser.asm`.
- Documented implementation in `docs/day-10.md`.

### Day 11 – Keyboard State Management
- Implemented an 8-bit keyboard state bitmap.
- Added state tracking for A, B and four arrow keys.
- Used OR, AND and NOT instructions for key press/release.
- Implemented shared keyboard state update routine.
- Added hexadecimal keyboard state display.
- Tested simultaneous key presses in QEMU.
- Verified bitmap values from `00` to `3F`.
- Created `boot/day11_keyboard_state.asm`.
- Documented implementation in `docs/day-11.md`.

### Day 12 – Modifier Keys and Keyboard Combinations
- Implemented Left Shift and Right Shift tracking.
- Implemented Left Ctrl and Left Alt tracking.
- Used a modifier-state bitmap to track held modifier keys.
- Implemented correct make and break handling for modifier keys.
- Detected Shift+A combination.
- Detected Ctrl+A combination.
- Detected Alt+A combination.
- Tested multiple simultaneous modifier combinations.
- Successfully assembled a 512-byte boot sector.
- Tested all combinations successfully in QEMU.
- Created `boot/day12_modifier_keys.asm`.
- Documented implementation in `docs/day-12.md`.

**Status:** Completed at the experimental level.

### Day 13 – Extended Keyboard Handling
- Implemented E0 extended scan-code prefix handling.
- Added Right Ctrl detection using E0 1D and E0 9D.
- Added Right Alt detection using E0 38 and E0 B8.
- Extended modifier-state bitmap to track six physical modifier keys.
- Preserved Left/Right Shift and Left Ctrl/Alt tracking.
- Detected modifier combinations with A.
- Fixed and verified Left Ctrl detection.
- Tested all modifier combinations successfully in QEMU.
- Confirmed the boot sector is exactly 512 bytes.
- Created `boot/day13_extended_keyboard.asm`.
- Documented implementation in `docs/day-13.md`.

**Status:** Completed at the experimental level.

### Day 14 — Extended Navigation Keys
- Implemented handling of E0-prefixed extended keyboard scan codes.
- Detected Up, Down, Left, Right, Home, End, Insert and Delete keys.
- Distinguished key press and release events.
- Used an IRQ1 handler and ring buffer for keyboard input.
- Verified all 8 keys in QEMU.
- Confirmed the boot sector remains 512 bytes.

### Day 15 — Basic Keyboard Driver
- Implemented scan-code to ASCII translation.
- Added lowercase and uppercase alphabet mapping.
- Added Shift-sensitive number and symbol mapping.
- Implemented Space, Enter and Backspace handling.
- Integrated keyboard input buffering with IRQ1.
- Verified keyboard translation successfully in QEMU.
- Confirmed boot sector size of 512 bytes.

## Day 16: Advanced Keyboard Modifier Handling
- Implemented independent Left Shift and Right Shift tracking.
- Added Caps Lock toggle with proper make/break handling.
- Implemented Caps Lock + Shift XOR-based letter case handling.
- Added Shift-sensitive number symbols.
- Tested modifier combinations successfully in QEMU.
- Boot sector size: 512 bytes.

## Day 17: Advanced Keyboard Driver
- Improved IRQ1-based keyboard input handling.
- Implemented a 16-byte circular buffer with 15 usable entries.
- Added ring-buffer overflow detection.
- Added an internal dropped-event counter.
- Preserved unread keyboard data when the buffer is full.
- Tested keyboard functionality successfully in QEMU.
- Boot sector size: 512 bytes.

## Day 18: Ring Buffer Overflow Verification
- Built a controlled ring-buffer overflow test.
- Verified 15 usable entries in a 16-byte circular buffer.
- Confirmed the 16th event is rejected when the buffer is full.
- Verified the dropped-event counter increments.
- Confirmed original events A–O remain intact.
- Verified the buffer becomes empty after consuming all events.
- Controlled software tests passed in QEMU.
- Boot sector size: 512 bytes.

## Roadmap
- [x] Basic BIOS boot sector
- [x] Boot using QEMU
- [x] CPU and memory fundamentals
- [x] Interrupt fundamentals
- [x] Basic BIOS keyboard input experiment
- [x] BIOS keyboard buffer and BDA experiments
- [x] Direct hardware keyboard interrupt experiments (IRQ1)
- [x] Keyboard scan-code parser
- [x] Keyboard state management
- [x] Modifier keys and keyboard combinations
- [ ] Build a more complete keyboard driver
- [ ] Enter protected mode and 64-bit mode
- [ ] Build a kernel
- [ ] Memory management
- [ ] Timer and interrupt handling
- [ ] Process scheduling
- [ ] Filesystem
- [ ] Shell and user programs

## Current Status

Completed the first eighteen days of foundational OS development.

The project has progressed from a basic BIOS boot sector to keyboard polling,
BIOS keyboard-buffer exploration, interrupt-driven keyboard input using IRQ1,
scan-code parsing, keyboard state management, modifier-key handling, and
ring-buffer overflow detection.

The next phase will focus on strengthening keyboard input handling and
moving toward protected mode and kernel development.

This project documents both implementation and learning.
