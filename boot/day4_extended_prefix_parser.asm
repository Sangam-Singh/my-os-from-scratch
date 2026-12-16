bits 16
org 0x7c00

start:
    mov ax, 0
    mov ds, ax

wait_key:
    mov dx, 0x64

check_status:
    in al, dx
    test al, 1
    jz check_status

    mov dx, 0x60
    in al, dx

    cmp al, 0xE0
    je extended_prefix

    cmp byte [extended], 1
    jne start

    mov byte [extended], 0

    cmp al, 0x48
    je up_arrow

    jmp start

extended_prefix:
    mov byte [extended], 1
    jmp wait_key

up_arrow:
    mov al, 'U'
    mov ah, 0x0E
    int 0x10

    jmp start

extended:
    db 0

times 510-($-$$) db 0
dw 0xaa55
