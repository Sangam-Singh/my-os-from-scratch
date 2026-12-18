
bits 16
org 0x7c00

start:
    xor ax, ax
    mov ds, ax
    mov es, ax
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

    test al, 0x80
    jnz key_release

key_press:
    cmp bl, 0x2A
    je left_shift_press
    cmp bl, 0x36
    je right_shift_press
    cmp bl, 0x1D
    je ctrl_press
    cmp bl, 0x38
    je alt_press

    cmp bl, 0x1E
    je press_a
    cmp bl, 0x30
    je press_b
    cmp bl, 0x2E
    je press_c
    jmp main

key_release:
    cmp bl, 0xAA
    je left_shift_release
    cmp bl, 0xB6
    je right_shift_release
    cmp bl, 0x9D
    je ctrl_release
    cmp bl, 0xB8
    je alt_release

    cmp bl, 0x9E
    je release_a
    cmp bl, 0xB0
    je release_b
    cmp bl, 0xAE
    je release_c
    jmp main

left_shift_press:
    or byte [modifier_state], 00000001b
    jmp modifier_display

right_shift_press:
    or byte [modifier_state], 00000010b
    jmp modifier_display

ctrl_press:
    or byte [modifier_state], 00000100b
    jmp modifier_display

alt_press:
    or byte [modifier_state], 00001000b
    jmp modifier_display

left_shift_release:
    and byte [modifier_state], 11111110b
    jmp modifier_display

right_shift_release:
    and byte [modifier_state], 11111101b
    jmp modifier_display

ctrl_release:
    and byte [modifier_state], 11111011b
    jmp modifier_display

alt_release:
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
    jmp display

display:
    mov ah, 0x0E
    int 0x10
    call show_state
    call check_a
    call show_modifiers
    call check_shift_a
    call check_ctrl_a
    jmp main

modifier_display:
    call show_modifiers
    call check_shift_a
    call check_ctrl_a
    jmp main

show_state:
    mov al, '['
    mov ah, 0x0E
    int 0x10
    mov al, [key_state]
    call print_hex
    mov al, ']'
    mov ah, 0x0E
    int 0x10
    ret

show_modifiers:
    mov al, ' '
    mov ah, 0x0E
    int 0x10
    mov al, 'M'
    int 0x10
    mov al, '['
    int 0x10
    mov al, [modifier_state]
    call print_hex
    mov al, ']'
    mov ah, 0x0E
    int 0x10
    ret

check_a:
    test byte [key_state], 00000001b
    jz a_not_pressed
    mov al, ' '
    jmp a_display
a_not_pressed:
    mov al, ' '
a_display:
    mov ah, 0x0E
    int 0x10
    mov al, 'A'
    int 0x10
    mov al, ':'
    int 0x10
    test byte [key_state], 00000001b
    jz a_zero
    mov al, '1'
    jmp a_print
a_zero:
    mov al, '0'
a_print:
    int 0x10
    ret

check_shift_a:
    push ax
    mov al, ' '
    mov ah, 0x0E
    int 0x10
    mov al, 'S'
    int 0x10
    mov al, '+'
    int 0x10
    mov al, 'A'
    int 0x10
    mov al, ':'
    int 0x10

    test byte [key_state], 00000001b
    jz shift_a_no
    test byte [modifier_state], 00000011b
    jz shift_a_no

    mov al, '1'
    jmp shift_a_print
shift_a_no:
    mov al, '0'
shift_a_print:
    mov ah, 0x0E
    int 0x10
    pop ax
    ret

check_ctrl_a:
    push ax
    mov al, ' '
    mov ah, 0x0E
    int 0x10
    mov al, 'C'
    int 0x10
    mov al, 'T'
    int 0x10
    mov al, 'R'
    int 0x10
    mov al, 'L'
    int 0x10
    mov al, '+'
    int 0x10
    mov al, 'A'
    int 0x10
    mov al, ':'
    int 0x10

    test byte [key_state], 00000001b
    jz ctrl_a_no
    test byte [modifier_state], 00000100b
    jz ctrl_a_no

    mov al, '1'
    jmp ctrl_a_print
ctrl_a_no:
    mov al, '0'
ctrl_a_print:
    mov ah, 0x0E
    int 0x10
    pop ax
    ret

print_hex:
    push ax
    push bx
    mov bl, al
    shr al, 4
    call print_digit
    mov al, bl
    and al, 0x0F
    call print_digit
    pop bx
    pop ax
    ret

print_digit:
    cmp al, 9
    jbe digit_number
    add al, 7
digit_number:
    add al, '0'
    mov ah, 0x0E
    int 0x10
    ret

key_state db 0
modifier_state db 0

times 510-($-$$) db 0
dw 0xAA55
