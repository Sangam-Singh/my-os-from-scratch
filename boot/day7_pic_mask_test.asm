bits 16
org 0x7C00

start:
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7C00

    mov si, msg
    call print

    ; Read Master PIC Interrupt Mask Register
    in al, 0x21
    mov [pic_mask], al

    mov si, result
    call print

    mov al, [pic_mask]
    call print_byte

    mov si, newline
    call print

    jmp $

print:
    mov ah, 0x0E
.next:
    lodsb
    test al, al
    jz .done
    int 0x10
    jmp .next
.done:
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

msg db 'Master PIC Interrupt Mask Register', 13, 10, 0
result db 'PIC mask: 0x', 0
newline db 13, 10, 0

pic_mask db 0
temp_byte db 0

times 510-($-$$) db 0
dw 0xAA55
