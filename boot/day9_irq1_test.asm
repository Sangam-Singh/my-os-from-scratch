
bits 16
org 0x7c00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    ; Install our IRQ1 interrupt handler (INT 09h)
    mov word [0x24], irq1_handler
    mov word [0x26], 0x0000

    ; Unmask IRQ1 on the Master PIC
    in al, 0x21
    and al, 0xFD
    out 0x21, al

    mov si, message
    call puts

    sti

main:
    cli
    cmp byte [key_ready], 0
    je no_key

    mov al, [last_scan]
    mov byte [key_ready], 0
    sti

    ; Display captured scan code
    call print_hex

    mov al, 13
    call putc
    mov al, 10
    call putc

    jmp main

no_key:
    sti
    jmp main

; --------------------------------
; IRQ1 Handler - Interrupt Vector 09h
; --------------------------------
irq1_handler:
    pusha
    push ds

    xor ax, ax
    mov ds, ax

    ; Read keyboard scan code
    in al, 0x60
    mov [last_scan], al
    mov byte [key_ready], 1

    ; Send End Of Interrupt to Master PIC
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

message db 'IRQ1 Keyboard Test', 13, 10
        db 'Press keys to see scan codes:', 13, 10, 0

last_scan db 0
key_ready db 0

times 510-($-$$) db 0
dw 0xAA55
