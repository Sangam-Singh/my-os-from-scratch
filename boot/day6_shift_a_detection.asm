
bits 16
org 0x7c00

start:
    xor ax, ax
    mov ds, ax
    mov byte [key_state], 0
    mov byte [modifier_state], 0

wait_key:
    mov dx, 0x64

check_status:
    in al, dx
    test al, 1
    jz check_status

    mov dx, 0x60
    in al, dx

    test al, 0x80
    jnz key_release

key_press:
    cmp al, 0x2A
    je press_left_shift

    cmp al, 0x36
    je press_right_shift

    cmp al, 0x1D
    je press_ctrl

    cmp al, 0x38
    je press_alt

    cmp al, 0x1E
    je press_a

    cmp al, 0x30
    je press_b

    cmp al, 0x2E
    je press_c

    jmp wait_key

key_release:
    and al, 0x7F

    cmp al, 0x2A
    je release_left_shift

    cmp al, 0x36
    je release_right_shift

    cmp al, 0x1D
    je release_ctrl

    cmp al, 0x38
    je release_alt

    cmp al, 0x1E
    je release_a

    cmp al, 0x30
    je release_b

    cmp al, 0x2E
    je release_c

    jmp wait_key

press_left_shift:
    or byte [modifier_state], 00000001b
    jmp modifier_display

release_left_shift:
    and byte [modifier_state], 11111110b
    jmp modifier_display

press_right_shift:
    or byte [modifier_state], 00000010b
    jmp modifier_display

release_right_shift:
    and byte [modifier_state], 11111101b
    jmp modifier_display

press_ctrl:
    or byte [modifier_state], 00000100b
    jmp modifier_display

release_ctrl:
    and byte [modifier_state], 11111011b
    jmp modifier_display

press_alt:
    or byte [modifier_state], 00001000b
    jmp modifier_display

release_alt:
    and byte [modifier_state], 11110111b
    jmp modifier_display

press_a:
    or byte [key_state], 00000001b
    mov al, 'A'
    jmp display

release_a:
    and byte [key_state], 11111110b
    mov al, 'a'
    jmp display

press_b:
    or byte [key_state], 00000010b
    mov al, 'B'
    jmp display

release_b:
    and byte [key_state], 11111101b
    mov al, 'b'
    jmp display

press_c:
    or byte [key_state], 00000100b
    mov al, 'C'
    jmp display

release_c:
    and byte [key_state], 11111011b
    mov al, 'c'

display:
    mov ah, 0x0E
    int 0x10

    call show_state
    call check_a
    call show_modifiers
    call check_shift_a

    jmp wait_key

modifier_display:
    call show_modifiers
    call check_shift_a
    jmp wait_key

show_state:
    push ax
    push bx

    mov al, ' '
    mov ah, 0x0E
    int 0x10

    mov al, '['
    mov ah, 0x0E
    int 0x10

    mov al, [key_state]
    mov bl, al

    shr al, 4
    call print_hex

    mov al, bl
    and al, 0x0F
    call print_hex

    mov al, ']'
    mov ah, 0x0E
    int 0x10

    pop bx
    pop ax
    ret

check_a:
    push ax

    mov al, ' '
    mov ah, 0x0E
    int 0x10

    mov al, 'A'
    mov ah, 0x0E
    int 0x10

    mov al, ':'
    mov ah, 0x0E
    int 0x10

    test byte [key_state], 00000001b
    jz a_not_pressed

    mov al, '1'
    jmp show_a_status

a_not_pressed:
    mov al, '0'

show_a_status:
    mov ah, 0x0E
    int 0x10

    pop ax
    ret

show_modifiers:
    push ax
    push bx

    mov al, ' '
    mov ah, 0x0E
    int 0x10

    mov al, 'M'
    mov ah, 0x0E
    int 0x10

    mov al, '['
    mov ah, 0x0E
    int 0x10

    mov al, [modifier_state]
    mov bl, al

    shr al, 4
    call print_hex

    mov al, bl
    and al, 0x0F
    call print_hex

    mov al, ']'
    mov ah, 0x0E
    int 0x10

    pop bx
    pop ax
    ret

check_shift_a:
    push ax

    test byte [key_state], 00000001b
    jz shift_a_no

    test byte [modifier_state], 00000011b
    jz shift_a_no

    mov al, ' '
    mov ah, 0x0E
    int 0x10

    mov al, 'S'
    mov ah, 0x0E
    int 0x10

    mov al, '+'
    mov ah, 0x0E
    int 0x10

    mov al, 'A'
    mov ah, 0x0E
    int 0x10

    mov al, ':'
    mov ah, 0x0E
    int 0x10

    mov al, '1'
    jmp shift_a_display

shift_a_no:
    mov al, ' '
    mov ah, 0x0E
    int 0x10

    mov al, 'S'
    mov ah, 0x0E
    int 0x10

    mov al, '+'
    mov ah, 0x0E
    int 0x10

    mov al, 'A'
    mov ah, 0x0E
    int 0x10

    mov al, ':'
    mov ah, 0x0E
    int 0x10

    mov al, '0'

shift_a_display:
    mov ah, 0x0E
    int 0x10

    pop ax
    ret

print_hex:
    cmp al, 9
    jbe print_digit
    add al, 7

print_digit:
    add al, '0'
    mov ah, 0x0E
    int 0x10
    ret

key_state:
    db 0

modifier_state:
    db 0

times 510-($-$$) db 0
dw 0xAA55

