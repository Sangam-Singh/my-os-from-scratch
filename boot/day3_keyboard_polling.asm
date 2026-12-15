bits 16
org 0x7c00

start:
    mov dx, 0x64

wait_key:
    in al, dx
    test al, 1
    jz wait_key

    mov dx, 0x60
    in al, dx

    mov bl, al

    mov al, bl
    shr al, 4
    call print_hex

    mov al, bl
    and al, 0x0F
    call print_hex

    mov al, ' '
    mov ah, 0x0E
    int 0x10

    jmp start

print_hex:
    and al, 0x0F
    cmp al, 9
    jbe digit
    add al, 55
    jmp display

digit:
    add al, 48

display:
    mov ah, 0x0E
    int 0x10
    ret

times 510-($-$$) db 0
dw 0xaa55
