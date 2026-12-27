# Day 14 — Extended Navigation Keys

## Objective
Handle extended keyboard scan codes using the `E0` prefix and detect key press and release events.

## Concepts Learned
- Extended scan-code prefix (`0xE0`)
- Make codes (key press)
- Break codes (key release)
- Extended navigation-key identification
- Keyboard interrupt handling with IRQ1
- Ring buffer for keyboard events

## Keys Implemented

| Key | Make Code | Break Code | Output |
|---|---|---|---|
| Up | E0 48 | E0 C8 | U |
| Down | E0 50 | E0 D0 | D |
| Left | E0 4B | E0 CB | L |
| Right | E0 4D | E0 CD | R |
| Home | E0 47 | E0 C7 | H |
| End | E0 4F | E0 CF | E |
| Insert | E0 52 | E0 D2 | I |
| Delete | E0 53 | E0 D3 | X |

## Implementation
- Installed an IRQ1 keyboard interrupt handler.
- Stored keyboard scan codes in a ring buffer.
- Detected the `E0` extended prefix.
- Identified eight extended navigation keys.
- Distinguished key presses (`+`) from releases (`-`).

## Testing
- NASM assembly completed successfully.
- Boot sector size verified as 512 bytes.
- All eight navigation keys were tested in QEMU.
- Both press and release events were detected successfully.

## Outcome
Successfully implemented and tested extended navigation-key handling.

## Limitations
- Handles the eight navigation keys listed above.
- Does not implement the complete extended keyboard scan-code set.
- Does not handle the special `E1` Pause/Break sequence.

