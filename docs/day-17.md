# Day 17: Advanced Keyboard Driver

## Objective
Improve keyboard input reliability using an interrupt-driven keyboard driver and a circular buffer with overflow detection.

## Concepts Learned
- IRQ1 keyboard interrupt handling.
- Circular buffer implementation.
- Head and tail pointer management.
- Ring-buffer overflow detection.
- Tracking dropped keyboard events.
- Scan-code processing.
- Independent modifier-key state management.

## Implementation
Created `boot/day17_keyboard_driver.asm`.

Features:
- Uses IRQ1 to receive keyboard input.
- Implements a 16-byte circular buffer with 15 usable entries.
- Prevents unread keyboard data from being overwritten.
- Increments an internal dropped-event counter when the buffer is full.
- Maintains independent Left Shift and Right Shift states.
- Supports Caps Lock and Shift combinations.
- Handles number-row symbols, Space, Enter and Backspace.

## QEMU Testing
- [x] Normal character input.
- [x] Caps Lock handling.
- [x] Left Shift and Right Shift.
- [x] Caps Lock + Shift combinations.
- [x] Shift-sensitive number symbols.
- [x] Space, Enter and Backspace.
- [x] Boot sector successfully assembled to 512 bytes.

Note: The overflow counter is implemented but has not yet been independently verified under a confirmed overflow condition.

## Result
Keyboard functionality tests passed in QEMU.

Boot sector size: 512 bytes.

## Key Takeaway
A reliable keyboard driver must protect unread input from being overwritten when its circular buffer becomes full.
