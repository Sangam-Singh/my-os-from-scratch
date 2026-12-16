# Day 4 - Keyboard Driver Fundamentals

## Topics Learned
- Keyboard scan codes
- Make codes and break codes
- Scan-code to character mapping
- Keyboard controller ports 0x60 and 0x64
- Extended scan-code prefix (0xE0)
- Arrow-key detection

## Practical Experiments
1. Mapped A, B, C, D and E to lowercase characters.
2. Ignored ordinary key-release codes.
3. Experimented with E0 prefix detection.
4. Read arrow-key scan-code bytes.
5. Detected all four arrow keys in QEMU.

## Arrow Key Results

| Key | Press | Release |
|---|---|---|
| Up | 0x48 | 0xC8 |
| Right | 0x4D | 0xCD |
| Left | 0x4B | 0xCB |
| Down | 0x50 | 0xD0 |

## Current Limitations
- Not a complete keyboard driver.
- Reliable E0 prefix parsing is not implemented.
- No complete keyboard mapping.
- No modifier-key handling.
- Still uses BIOS INT 10h for displaying characters.

## Next Step
Develop reliable keyboard event handling.
