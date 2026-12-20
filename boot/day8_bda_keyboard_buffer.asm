
bits 16
org 0x7c00

start:
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    mov ax, 0x0040
    mov es, ax

    mov si, message
    call print_string

display:
    mov si, head_msg
    call print_string

    mov ax, [es:0x001A]
    call print_hex_word

    mov si, tail_msg
    call print_string

    mov ax, [es:0x001C]
    call print_hex_word

    mov al, 13
    call putc

    jmp display

print_string:
    lodsb
    cmp al, 0
    je done
    call putc
    jmp print_string

done:
    ret

print_hex_word:
    push ax
    push bx

    mov bx, ax
    mov al, bh
    call print_hex
    mov al, bl
    call print_hex

    pop bx
    pop ax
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

message db 'BIOS Data Area - Keyboard Buffer', 13, 10, 0
head_msg db 'HEAD: 0x', 0
tail_msg db '  TAIL: 0x', 0

times 510-($-$$) db 0
dw 0xAA55
