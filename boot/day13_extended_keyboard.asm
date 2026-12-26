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
    jne .check_extended
    mov byte [extended], 1
    ret

.check_extended:
    cmp byte [extended], 1
    jne .normal

    mov byte [extended], 0
    mov dh, 1
    test al, 0x80
    jz .extended_decode
    mov dh, 0

.extended_decode:
    and al, 0x7F
    cmp al, 0x1D
    jne .right_alt
    mov bl, 16
    jmp update_modifier

.right_alt:
    cmp al, 0x38
    jne .done
    mov bl, 32
    jmp update_modifier

.normal:
    mov dh, 1
    test al, 0x80
    jz .normal_decode
    mov dh, 0

.normal_decode:
    and al, 0x7F

    cmp al, 0x2A
    jne .right_shift
    mov bl, 1
    jmp update_modifier

.right_shift:
    cmp al, 0x36
    jne .ctrl
    mov bl, 2
    jmp update_modifier

.ctrl:
    cmp al, 0x1D
    jne .alt
    mov bl, 4
    jmp update_modifier

.alt:
    cmp al, 0x38
    jne .check_a
    mov bl, 8
    jmp update_modifier

.check_a:
    cmp al, 0x1E
    jne .done
    test dh, dh
    jz .done

    test byte [modifiers], 3
    jz .check_ctrl
    mov si, shift_msg
    call puts

.check_ctrl:
    test byte [modifiers], 04h
    jnz .print_ctrl
    test byte [modifiers], 10h
    jz .check_alt

.print_ctrl:
    mov si, ctrl_msg
    call puts

.check_alt:
    test byte [modifiers], 28h
    jz .check_none
    mov si, alt_msg
    call puts

.check_none:
    cmp byte [modifiers], 0
    jne .done
    mov si, plain_msg
    call puts

.done:
    ret

update_modifier:
    test dh, dh
    jz .release
    or [modifiers], bl
    ret

.release:
    not bl
    and [modifiers], bl
    ret

puts:
    lodsb
    test al, al
    jz .puts_done
    call putc
    jmp puts

.puts_done:
    ret

putc:
    mov ah, 0x0E
    mov bh, 0
    int 0x10
    ret

message db 'Day 13 Extended Keyboard',13,10
        db 'Test Right Ctrl/Alt + A',13,10,0

shift_msg db 'SHIFT+A',13,10,0
ctrl_msg db 'CTRL+A',13,10,0
alt_msg db 'ALT+A',13,10,0
plain_msg db 'A',13,10,0

buffer times 16 db 0
head db 0
tail db 0
modifiers db 0
extended db 0

times 510-($-$$) db 0
dw 0xAA55
