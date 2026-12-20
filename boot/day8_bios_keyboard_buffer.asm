
bits 16
org 0x7c00

start:
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    mov si, message
    call print_string

wait_key:
    mov ah, 0x00
    int 0x16

    mov [ascii], al
    mov [scan], ah

    cmp byte [ascii], 27
    je exit

    mov si, ascii_msg
    call print_string
    mov al, [ascii]
    call print_hex

    mov si, scan_msg
    call print_string
    mov al, [scan]
    call print_hex

    mov al, 13
    call putc
    mov al, 10
    call putc

    jmp wait_key

exit:
    mov si, exit_msg
    call print_string

hang:
    jmp hang

print_string:
    lodsb
    cmp al, 0
    je print_done
    call putc
    jmp print_string

print_done:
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

message db 'Press keys (ESC to exit):', 13, 10, 0
ascii_msg db 'ASCII: 0x', 0
scan_msg db '  SCAN: 0x', 0
exit_msg db 13, 10, 'Exiting...', 0

ascii db 0
scan db 0

times 510-($-$$) db 0
dw 0xAA55
