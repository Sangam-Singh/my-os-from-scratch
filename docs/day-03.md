# Day 3 - First Keyboard Input Experiment

## Topics Learned
- BIOS keyboard services
- INT 16h keyboard interrupt
- INT 10h video interrupt
- ASCII characters
- Keyboard scan codes
- Reading keyboard input

## Practical Implementation

Created a bootloader that continuously reads keyboard input
using BIOS INT 16h and displays the character using INT 10h.

## Important Concepts

- AH = 0x00 with INT 16h waits for a key.
- AL contains the ASCII character.
- AH contains the keyboard scan code.
- INT 10h displays the character.

## Result

Successfully booted in QEMU and tested keyboard input.

## Current Limitation

This experiment uses BIOS keyboard services.
It is not yet a direct hardware keyboard driver.

## Next Step

Understand keyboard hardware input and develop our own
keyboard handling mechanism.
