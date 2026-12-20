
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

wait_key:
    mov ah, 0x01
    int 0x16
    jz wait_key

    ; Read the BIOS keyboard buffer head pointer
    mov bx, [es:0x001A]

    ; Read the 16-bit keyboard entry
    mov ax, [es:bx]
    mov [buffer_word], ax

    mov si, word_msg
    call print_string

    mov ax, [buffer_word]
    call print_hex_word

    mov si, ascii_msg
    call print_string

    mov ax, [buffer_word]
    call print_hex

    mov si, scan_msg
    call print_string

    mov ax, [buffer_word]
    mov al, ah
    call print_hex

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

print_hex_word:
    push ax
    mov al, ah
    call print_hex
    pop ax
    call print_hex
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

message db 'Press one key to inspect BIOS buffer:', 13, 10, 0
word_msg db 'WORD: 0x', 0
ascii_msg db 13, 10, 'ASCII: 0x', 0
scan_msg db 13, 10, 'SCAN: 0x', 0

buffer_word dw 0

times 510-($-$$) db 0
dw 0xAA55
