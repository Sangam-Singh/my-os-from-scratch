
bits 16
org 0x7c00

start:
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    mov byte [previous], 0xFF

    mov si, message
    call print_string

check_flags:
    mov ah, 0x02
    int 0x16

    cmp al, [previous]
    je check_flags

    mov [previous], al
    mov [current], al

    mov si, flag_msg
    call print_string

    mov al, [current]
    call print_hex

    mov al, 13
    call putc
    mov al, 10
    call putc

    jmp check_flags

print_string:
    lodsb
    cmp al, 0
    je done
    call putc
    jmp print_string

done:
    ret

print_hex:
    push ax
    push bx
    mov bl, al

    shr al, 4
    call digit

    mov al, bl
    and al, 0x0F
    call digit

    pop bx
    pop ax
    ret

digit:
    cmp al, 9
    jbe number
    add al, 7

number:
    add al, '0'
    call putc
    ret

putc:
    mov ah, 0x0E
    int 0x10
    ret

message db 'BIOS keyboard flags test.', 13, 10
        db 'Press and release Shift, Ctrl, Alt.', 13, 10, 0

flag_msg db 'Flags: 0x', 0

previous db 0
current db 0

times 510-($-$$) db 0
dw 0xAA55
