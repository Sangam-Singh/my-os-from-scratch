
bits 16
org 0x7c00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    ; Install IRQ1 handler at INT 09h
    mov word [0x24], irq1_handler
    mov word [0x26], 0x0000

    ; Unmask IRQ1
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
    je buffer_empty

    ; Read one scan code
    xor bx, bx
    mov bl, [head]
    mov al, [buffer + bx]

    ; Advance HEAD circularly
    inc bl
    and bl, 0x0F
    mov [head], bl

    sti

    call print_hex

    mov al, ' '
    call putc

    jmp main

buffer_empty:
    sti
    jmp main

; --------------------------------
; IRQ1 Interrupt Handler
; --------------------------------
irq1_handler:
    pusha
    push ds

    xor ax, ax
    mov ds, ax

    ; Read scan code
    in al, 0x60

    ; Calculate next TAIL
    xor bx, bx
    mov bl, [tail]
    mov dl, bl
    inc dl
    and dl, 0x0F

    ; Check whether buffer is full
    cmp dl, [head]
    je buffer_full

    ; Store scan code
    xor bh, bh
    mov [buffer + bx], al
    mov [tail], dl

buffer_full:
    ; Send EOI to Master PIC
    mov al, 0x20
    out 0x20, al

    pop ds
    popa
    iret

; --------------------------------
; Display routines
; --------------------------------
puts:
    lodsb
    or al, al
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

message db 'IRQ1 Circular Buffer Test', 13, 10
        db 'Press and release keys:', 13, 10, 0

; Circular buffer: 16 slots, 15 usable
buffer times 16 db 0
head db 0
tail db 0

times 510-($-$$) db 0
dw 0xAA55
