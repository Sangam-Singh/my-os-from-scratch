
bits 16
org 0x7c00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    mov byte [head], 0
    mov byte [tail], 0
    mov byte [dropped], 0

    ; Install IRQ1 handler
    mov word [0x24], irq1_handler
    mov word [0x26], 0

    ; Unmask IRQ1
    in al, 0x21
    and al, 0xFD
    out 0x21, al

    mov si, message
    call puts

    ; Start five-second collection period
    sti
    mov ah, 0
    int 0x1A
    mov [start_tick], dx

wait_period:
    mov ah, 0
    int 0x1A
    mov ax, dx
    sub ax, [start_tick]
    cmp ax, 91
    jb wait_period

    ; Stop collecting keyboard events
    cli
    in al, 0x21
    or al, 2
    out 0x21, al
    sti

    mov si, received_message
    call puts

; Drain the buffer
drain:
    cli
    mov al, [head]
    cmp al, [tail]
    je drain_done

    xor bx, bx
    mov bl, [head]
    mov al, [buffer + bx]

    inc bl
    and bl, 0x0F
    mov [head], bl
    sti

    call print_hex
    mov al, ' '
    call putc
    jmp drain

drain_done:
    sti

    mov si, dropped_message
    call puts

    mov al, [dropped]
    call print_hex

finished:
    cli
    hlt
    jmp finished

; --------------------------------
; IRQ1 Handler
; --------------------------------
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
    je overflow

    mov [buffer + bx], al
    mov [tail], dl
    jmp send_eoi

overflow:
    inc byte [dropped]

send_eoi:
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

message db 'IRQ1 Overflow Test', 13, 10
        db 'Press many keys for 5 seconds!', 13, 10, 0

received_message db 13, 10, 'Buffered scan codes:', 13, 10, 0
dropped_message db 13, 10, 'Dropped events: ', 0

buffer times 16 db 0
head db 0
tail db 0
dropped db 0
start_tick dw 0

times 510-($-$$) db 0
dw 0xAA55
