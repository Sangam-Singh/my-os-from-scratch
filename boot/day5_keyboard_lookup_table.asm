
bits 16
org 0x7c00

start:
    mov ax, 0
    mov ds, ax

    mov dx, 0x64
wait_key:
    in al, dx
    test al, 1
    jz wait_key

    mov dx, 0x60
    in al, dx

    mov bl, al

    test al, 0x80
    jnz key_release

key_press:
    mov si, key_table
    mov cx, 3

search_press:
    cmp bl, [si]
    je found_press
    add si, 3
    loop search_press
    jmp start

found_press:
    mov al, [si+1]
    jmp display

key_release:
    and bl, 0x7F

    mov si, key_table
    mov cx, 3

search_release:
    cmp bl, [si]
    je found_release
    add si, 3
    loop search_release
    jmp start

found_release:
    mov al, [si+2]

display:
    mov ah, 0x0e
    int 0x10
    jmp start

key_table:
    db 0x1E, 'A', 'a'
    db 0x30, 'B', 'b'
    db 0x2E, 'C', 'c'

times 510-($-$$) db 0
dw 0xaa55
