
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

    mov si, message
    call puts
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
    je .eoi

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
    jne process_shift
    mov byte [extended], 0
    ret

process_shift:
    cmp al, 0x2A
    je shift_on
    cmp al, 0x36
    je shift_on
    cmp al, 0xAA
    je shift_off
    cmp al, 0xB6
    je shift_off

    test al, 0x80
    jnz process_return

    cmp al, 0x39
    je process_space
    cmp al, 0x1C
    je process_enter
    cmp al, 0x0E
    je process_backspace

    call translate_key
    ret

shift_on:
    mov byte [shift_state], 1
    ret

shift_off:
    mov byte [shift_state], 0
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

process_return:
    ret

translate_key:
    cmp al, 0x10
    jb check_numbers
    cmp al, 0x32
    ja check_numbers

    xor bx, bx
    mov bl, al
    sub bx, 0x10

    cmp byte [shift_state], 1
    jne normal_letter
    mov al, [shift_map+bx]
    jmp output_char

normal_letter:
    mov al, [normal_map+bx]
    jmp output_char

check_numbers:
    cmp al, 0x02
    jb translate_return
    cmp al, 0x0B
    ja translate_return

    xor bx, bx
    mov bl, al
    sub bx, 2

    cmp byte [shift_state], 1
    jne normal_number
    mov al, [shift_numbers+bx]
    jmp output_char

normal_number:
    mov al, [normal_numbers+bx]

output_char:
    test al, al
    jz translate_return
    call putc

translate_return:
    ret

puts:
    lodsb
    test al, al
    jz puts_done
    call putc
    jmp puts

puts_done:
    ret

putc:
    mov ah, 0x0E
    mov bh, 0
    int 0x10
    ret

message db 'Day 15 Keyboard Driver',13,10
        db 'Type letters and numbers.',13,10,0

; Exactly 35 positions: scan codes 0x10 through 0x32
normal_map db 'qwertyuiop',0,0,0,0,'asdfghjkl',0,0,0,0,0,'zxcvbnm'
shift_map  db 'QWERTYUIOP',0,0,0,0,'ASDFGHJKL',0,0,0,0,0,'ZXCVBNM'

normal_numbers db '1234567890'
shift_numbers db '!@#$%^&*()'

buffer times 16 db 0
head db 0
tail db 0
extended db 0
shift_state db 0

times 510-($-$$) db 0
dw 0xAA55

