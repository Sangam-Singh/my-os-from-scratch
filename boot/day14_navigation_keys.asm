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
    jne .check_prefix
    mov byte [extended], 1
    ret

.check_prefix:
    cmp byte [extended], 1
    jne .done
    mov byte [extended], 0

    mov byte [released], 0
    test al, 0x80
    jz .decode
    mov byte [released], 1

.decode:
    and al, 0x7F

    cmp al, 0x48
    jne .down
    mov byte [key_label], 'U'
    jmp show_event

.down:
    cmp al, 0x50
    jne .left
    mov byte [key_label], 'D'
    jmp show_event

.left:
    cmp al, 0x4B
    jne .right
    mov byte [key_label], 'L'
    jmp show_event

.right:
    cmp al, 0x4D
    jne .home
    mov byte [key_label], 'R'
    jmp show_event

.home:
    cmp al, 0x47
    jne .end
    mov byte [key_label], 'H'
    jmp show_event

.end:
    cmp al, 0x4F
    jne .insert
    mov byte [key_label], 'E'
    jmp show_event

.insert:
    cmp al, 0x52
    jne .delete
    mov byte [key_label], 'I'
    jmp show_event

.delete:
    cmp al, 0x53
    jne .done
    mov byte [key_label], 'X'
    jmp show_event

.done:
    ret

show_event:
    mov al, [key_label]
    call putc

    cmp byte [released], 1
    je .key_up

    mov al, '+'
    jmp .print_status

.key_up:
    mov al, '-'

.print_status:
    call putc
    mov al, ' '
    call putc
    ret

puts:
    lodsb
    test al, al
    jz .done
    call putc
    jmp puts
.done:
    ret

putc:
    mov ah, 0x0E
    mov bh, 0
    int 0x10
    ret

message db 'Day 14 Extended Navigation Keys',13,10
        db 'U/D/L/R/H/E/I/X + press, - release',13,10,0

buffer times 16 db 0
head db 0
tail db 0
extended db 0
released db 0
key_label db 0

times 510-($-$$) db 0
dw 0xAA55
