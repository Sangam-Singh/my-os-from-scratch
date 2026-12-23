# Day 11 – Keyboard State Management

## Objective

Implement keyboard state tracking using a bitmask.
The OS should remember which supported keys are
currently pressed and released.

## Architecture

Keyboard
   ↓
IRQ1 Interrupt Handler
   ↓
Circular Buffer
   ↓
Scan Code Parser
   ↓
Key Event Mapping
   ↓
Keyboard State Bitmap
   ↓
Hexadecimal State Display

## 1. Keyboard State Bitmap

Implemented an 8-bit variable:

    key_state db 0

Each bit represents one key.

| Bit | Key |
|-----|-----|
| 0 | A |
| 1 | B |
| 2 | Up |
| 3 | Down |
| 4 | Left |
| 5 | Right |
| 6 | Unused |
| 7 | Unused |

## 2. Updating Key States

### Key Press

Used the OR instruction to set a bit.

Example:

    or byte [key_state], 00000001b

This sets bit 0 without changing other bits.

### Key Release

Used NOT and AND to clear a bit.

Example:

    not bl
    and byte [key_state], bl

This clears the selected bit while preserving
the remaining key states.

## 3. Shared State Updater

Implemented a common update_key routine.

Each supported key provides:
- Its bitmask
- Press message
- Release message

The shared routine updates the bitmap and
displays the corresponding event.

## 4. Hexadecimal State Display

Implemented print_state and print_hex routines
to display the current keyboard bitmap.

Examples:

| Keys Pressed | Bitmap |
|--------------|--------|
| None | 00 |
| A | 01 |
| A + B | 03 |
| A + B + Left | 13 |
| A + B + Up + Left | 17 |
| All six keys | 3F |

## 5. QEMU Testing

Successfully tested:

- Individual key presses and releases.
- Simultaneous A and B presses.
- Releasing A while B remains pressed.
- All six supported keys together.
- Releasing all six keys.
- Correct bitmap transitions from 00 to 3F.

## 6. Concepts Learned

- Bitmask representation
- OR instruction
- AND instruction
- NOT instruction
- Keyboard state management
- Simultaneous key tracking
- Hexadecimal output

## 7. Limitations

- Only six keys are tracked.
- Assumes PS/2 Set 1 scan codes.
- Does not implement a complete keyboard driver.
- Special multi-byte sequences are not fully handled.
- Does not chain the original BIOS INT 09h handler.
- State tracking is limited to the supported keys.

## Files

- boot/day11_keyboard_state.asm
- docs/day-11.md

## Result

Successfully implemented and tested a basic
keyboard state bitmap in 16-bit real mode.

The OS can now remember multiple simultaneously
pressed keys rather than merely printing key events.
