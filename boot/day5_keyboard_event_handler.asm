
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
    jnz key_release

key_press:
    cmp al, 0x1E
    je key_a

    cmp al, 0x30
    je key_b

    cmp al, 0x2E
    je key_c

    jmp start

key_release:
    and al, 0x7F

    cmp al, 0x1E
    je release_a

    cmp al, 0x30
    je release_b

    cmp al, 0x2E
    je release_c

    jmp start

key_a:
    mov al, 'A'
    jmp display

key_b:
    mov al, 'B'
    jmp display

key_c:
    mov al, 'C'
    jmp display

release_a:
    mov al, 'a'
    jmp display

release_b:
    mov al, 'b'
    jmp display

release_c:
    mov al, 'c'

display:
    mov ah, 0x0e
    int 0x10
    jmp start

times 510-($-$$) db 0
dw 0xaa55
