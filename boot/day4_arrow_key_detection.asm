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

    cmp al, 0x48
    je up

    cmp al, 0x4D
    je right

    cmp al, 0x4B
    je left

    cmp al, 0x50
    je down

    jmp start

up:
    mov al, 'U'
    jmp display

right:
    mov al, 'R'
    jmp display

left:
    mov al, 'L'
    jmp display

down:
    mov al, 'D'

display:
    mov ah, 0x0E
    int 0x10
    jmp start

times 510-($-$$) db 0
dw 0xaa55
