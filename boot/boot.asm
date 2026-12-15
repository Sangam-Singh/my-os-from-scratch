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

    test bl, 0x80
    jnz key_released

key_pressed:
    mov al, 'P'
    jmp display_status

key_released:
    mov al, 'R'

display_status:
    mov ah, 0x0e
    int 0x10

    mov al, ' '
    mov ah, 0x0e
    int 0x10

    jmp start

times 510-($-$$) db 0
dw 0xaa55
