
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
    mov ah, 0x01
    int 0x16
    jz wait_key

    mov [peek1], al

    mov ah, 0x01
    int 0x16
    mov [peek2], al

    mov ah, 0x00
    int 0x16
    mov [read_key], al

    cmp byte [read_key], 27
    je exit

    mov si, msg1
    call print_string
    mov al, [peek1]
    call print_hex

    mov si, msg2
    call print_string
    mov al, [peek2]
    call print_hex

    mov si, msg3
    call print_string
    mov al, [read_key]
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

message db 'Press keys (ESC to exit):', 13, 10, 0
msg1 db 'Peek 1: 0x', 0
msg2 db '  Peek 2: 0x', 0
msg3 db '  Read: 0x', 0
exit_msg db 13, 10, 'Exiting...', 0

peek1 db 0
peek2 db 0
read_key db 0

times 510-($-$$) db 0
dw 0xAA55
