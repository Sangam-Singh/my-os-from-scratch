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

    cmp al, 0xE0
    je extended_key

    cmp al, 0x48
    je normal_key

    jmp start

extended_key:
    mov al, 'E'
    jmp display

normal_key:
    mov al, 'N'

display:
    mov ah, 0x0e
    int 0x10

    jmp start

times 510-($-$$) db 0
dw 0xaa55
