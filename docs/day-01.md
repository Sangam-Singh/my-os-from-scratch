# Day 1 - Boot Process and CPU Fundamentals

## Topics Learned
- BIOS and UEFI
- Bootloader and boot process
- NASM and QEMU
- CPU registers
- Memory addressing
- Stack and push/pop
- BIOS boot-sector structure

## Practical Work
Created a 512-byte BIOS boot sector using NASM.

The bootloader prints the character S and enters an infinite loop.

## Test Commands
nasm -f bin boot/boot.asm -o boot.bin

qemu-system-x86_64 -drive format=raw,file=boot.bin

## Result
Successfully booted the experiment in QEMU and displayed S.
