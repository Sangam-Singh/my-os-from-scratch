bits 16
org 0x7C00

start:
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7C00

    mov si, msg
    call print

    ; Read BIOS keyboard interrupt vector (INT 09h)
    xor ax, ax
    mov es, ax
    mov bx, 9*4

    mov ax, [es:bx]
    mov [offset_value], ax

    mov ax, [es:bx+2]
    mov [segment_value], ax

    mov si, msg_offset
    call print

    mov ax, [offset_value]
    call print_hex

    mov si, msg_segment
    call print

    mov ax, [segment_value]
    call print_hex

    jmp $

print:
    mov ah, 0x0E
.next:
    lodsb
    cmp al, 0
    je .done
    int 0x10
    jmp .next
.done:
    ret

print_hex:
    push ax
    push bx
    mov bx, ax

    mov al, bh
    call print_byte

    mov al, bl
    call print_byte

    pop bx
    pop ax
    ret

print_byte:
    mov [temp_byte], al
    push ax

    shr al, 4
    call print_digit

    mov al, [temp_byte]
    and al, 0x0F
    call print_digit

    pop ax
    ret

print_digit:
    cmp al, 9
    jbe .number
    add al, 7
.number:
    add al, '0'
    mov ah, 0x0E
    int 0x10
    ret

msg db 'BIOS INT 09h vector:', 13, 10, 0
msg_offset db 'Offset: 0x', 0
msg_segment db 13, 10, 'Segment: 0x', 0

offset_value dw 0
segment_value dw 0
temp_byte db 0

times 510-($-$$) db 0
dw 0xAA55
