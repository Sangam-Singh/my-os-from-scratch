bits 16
org 0x7c00

start:
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    mov byte [key_state], 0
    mov byte [modifier_state], 0

main:
    in al, 0x64
    test al, 1
    jz main

    in al, 0x60
    mov bl, al
    and al, 0x7F

    cmp al, 0x2A
    je ls
    cmp al, 0x36
    je rs
    cmp al, 0x1D
    je ctrl
    cmp al, 0x38
    je alt

    cmp al, 0x1E
    je key_a
    cmp al, 0x30
    je key_b
    cmp al, 0x2E
    je key_c
    jmp main

ls:
    mov di, modifier_state
    mov dl, 1
    jmp update

rs:
    mov di, modifier_state
    mov dl, 2
    jmp update

ctrl:
    mov di, modifier_state
    mov dl, 4
    jmp update

alt:
    mov di, modifier_state
    mov dl, 8
    jmp update

key_a:
    mov di, key_state
    mov dl, 1
    jmp update

key_b:
    mov di, key_state
    mov dl, 2
    jmp update

key_c:
    mov di, key_state
    mov dl, 4

update:
    test bl, 0x80
    jnz release
    or byte [di], dl
    jmp show

release:
    not dl
    and byte [di], dl

show:
    xor dh, dh

    test byte [key_state], 1
    jz print_state

    test byte [modifier_state], 3
    jz check_ctrl
    or dh, 1

check_ctrl:
    test byte [modifier_state], 4
    jz check_alt
    or dh, 2

check_alt:
    test byte [modifier_state], 8
    jz print_state
    or dh, 4

print_state:
    mov al, 'K'
    call putc
    mov al, '['
    call putc
    mov al, [key_state]
    call print_hex
    mov al, ']'
    call putc

    mov al, ' '
    call putc
    mov al, 'M'
    call putc
    mov al, '['
    call putc
    mov al, [modifier_state]
    call print_hex
    mov al, ']'
    call putc

    mov al, ' '
    call putc
    mov al, 'C'
    call putc
    mov al, '['
    call putc
    mov al, dh
    call print_hex
    mov al, ']'
    call putc

    mov al, 13
    call putc
    mov al, 10
    call putc
    jmp main

putc:
    mov ah, 0x0E
    int 0x10
    ret

print_hex:
    push ax
    push bx
    mov bl, al
    shr al, 4
    call digit
    mov al, bl
    and al, 0x0F
    call digit
    pop bx
    pop ax
    ret

digit:
    cmp al, 9
    jbe number
    add al, 7
number:
    add al, '0'
    call putc
    ret

key_state db 0
modifier_state db 0

times 510-($-$$) db 0
dw 0xAA55
