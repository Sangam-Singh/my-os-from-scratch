
bits 16
org 0x7c00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    mov word [0x24], irq1_handler
    mov word [0x26], 0

    in al, 0x21
    and al, 0xFD
    out 0x21, al
    sti

main:
    cli
    mov al, [head]
    cmp al, [tail]
    je .empty

    xor bx, bx
    mov bl, al
    mov al, [buffer+bx]
    inc bl
    and bl, 0x0F
    mov [head], bl
    sti
    call process_key
    jmp main

.empty:
    sti
    jmp main

irq1_handler:
    pusha
    push ds
    xor ax, ax
    mov ds, ax

    in al, 0x60
    xor bx, bx
    mov bl, [tail]
    mov dl, bl
    inc dl
    and dl, 0x0F

    cmp dl, [head]
    jne .store

    inc byte [dropped_events]
    jmp .eoi

.store:
    mov [buffer+bx], al
    mov [tail], dl

.eoi:
    mov al, 0x20
    out 0x20, al
    pop ds
    popa
    iret

process_key:
    cmp al, 0xE0
    jne process_extended
    mov byte [extended], 1
    ret

process_extended:
    cmp byte [extended], 1
    jne process_modifiers
    mov byte [extended], 0
    ret

process_modifiers:
    cmp al, 0x2A
    je left_shift_on
    cmp al, 0x36
    je right_shift_on
    cmp al, 0xAA
    je left_shift_off
    cmp al, 0xB6
    je right_shift_off

    cmp al, 0x3A
    je caps_make
    cmp al, 0xBA
    je caps_release

    test al, 0x80
    jnz process_return

    cmp al, 0x39
    je process_space
    cmp al, 0x1C
    je process_enter
    cmp al, 0x0E
    je process_backspace

    call translate_key

process_return:
    ret

left_shift_on:
    or byte [shift_state], 1
    ret

right_shift_on:
    or byte [shift_state], 2
    ret

left_shift_off:
    and byte [shift_state], 0FEh
    ret

right_shift_off:
    and byte [shift_state], 0FDh
    ret

caps_make:
    cmp byte [caps_pressed], 1
    je process_return
    mov byte [caps_pressed], 1
    xor byte [caps_state], 1
    ret

caps_release:
    mov byte [caps_pressed], 0
    ret

process_space:
    mov al, ' '
    call putc
    ret

process_enter:
    mov al, 13
    call putc
    mov al, 10
    call putc
    ret

process_backspace:
    mov al, 8
    call putc
    mov al, ' '
    call putc
    mov al, 8
    call putc
    ret

translate_key:
    cmp al, 0x10
    jb check_numbers
    cmp al, 0x32
    ja check_numbers

    xor bx, bx
    mov bl, al
    sub bx, 0x10

    mov dl, [caps_state]
    mov dh, [shift_state]
    test dh, dh
    jz check_case
    xor dl, 1

check_case:
    or dl, dl
    jz normal_letter
    mov al, [shift_map+bx]
    jmp output_char

normal_letter:
    mov al, [normal_map+bx]
    jmp output_char

check_numbers:
    cmp al, 0x02
    jb translate_done
    cmp al, 0x0B
    ja translate_done

    xor bx, bx
    mov bl, al
    sub bx, 2

    test byte [shift_state], 3
    jz normal_number
    mov al, [shift_numbers+bx]
    jmp output_char

normal_number:
    mov al, [normal_numbers+bx]

output_char:
    test al, al
    jz translate_done
    call putc

translate_done:
    ret

putc:
    mov ah, 0x0E
    mov bh, 0
    int 0x10
    ret

normal_map db 'qwertyuiop',0,0,0,0,'asdfghjkl',0,0,0,0,0,'zxcvbnm'
shift_map db 'QWERTYUIOP',0,0,0,0,'ASDFGHJKL',0,0,0,0,0,'ZXCVBNM'

normal_numbers db '1234567890'
shift_numbers db '!@#$%^&*()'

buffer times 16 db 0

head db 0
tail db 0
extended db 0
shift_state db 0
caps_state db 0
caps_pressed db 0

dropped_events db 0

times 510-($-$$) db 0
dw 0xAA55

