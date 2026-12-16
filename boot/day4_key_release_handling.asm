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
    test al, 0x80
    jnz start
    cmp al, 0x1E
    je key_a

    cmp al, 0x30
    je key_b

    cmp al, 0x2E
    je key_c

    cmp al, 0x20
    je key_d

    cmp al, 0x12
    je key_e

    jmp start

key_a:
    mov al, 'a'
    jmp display

key_b:
    mov al, 'b'
    jmp display

key_c:
    mov al, 'c'
    jmp display

key_d:
    mov al, 'd'
    jmp display

key_e:
    mov al, 'e'

display:
    mov ah, 0x0e
    int 0x10

    jmp start

times 510-($-$$) db 0
dw 0xaa55
