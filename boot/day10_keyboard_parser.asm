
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

call process_scan_code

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
; Keyboard Scan Code Parser
; --------------------------------
process_scan_code:

    ; Detect E0 extended prefix
    cmp al, 0xE0
    jne check_extended

    mov byte [extended], 1
    ret

check_extended:

    cmp byte [extended], 1
    jne normal_key

    ; Handle repeated E0 prefix safely
    cmp al, 0xE0
    je prefix_done

    ; Process extended scan code
    mov byte [extended], 0

    mov byte [key_released], 0
    test al, 0x80
    jz extended_make

    mov byte [key_released], 1

extended_make:
    and al, 0x7F

    ; Arrow key mappings
    cmp al, 0x48
    je up_arrow

    cmp al, 0x4B
    je left_arrow

    cmp al, 0x4D
    je right_arrow

    cmp al, 0x50
    je down_arrow

    ret
prefix_done:
    ret

normal_key:

    mov byte [key_released], 0

    ; Check break code
    test al, 0x80
    jz normal_make

    mov byte [key_released], 1

normal_make:
    and al, 0x7F

    ; A key = 0x1E
    cmp al, 0x1E
    je key_a

    ; B key = 0x30
    cmp al, 0x30
    je key_b

    ret
; --------------------------------
; A key events
; --------------------------------
key_a:

    cmp byte [key_released], 1
    je a_released

    mov si, msg_a_down
    call puts
    ret

a_released:

    mov si, msg_a_up
    call puts
    ret

; --------------------------------
; Left Arrow events
; --------------------------------
left_arrow:

    cmp byte [key_released], 1
    je left_released

    mov si, msg_left_down
    call puts
    ret

left_released:

    mov si, msg_left_up
    call puts
    ret
; --------------------------------
; B key events
; --------------------------------
key_b:
    cmp byte [key_released], 1
    je b_released

    mov si, msg_b_down
    call puts
    ret

b_released:
    mov si, msg_b_up
    call puts
    ret

; --------------------------------
; Arrow key events
; --------------------------------
up_arrow:
    cmp byte [key_released], 1
    je up_released

    mov si, msg_up_down
    call puts
    ret

up_released:
    mov si, msg_up_up
    call puts
    ret

right_arrow:
    cmp byte [key_released], 1
    je right_released

    mov si, msg_right_down
    call puts
    ret

right_released:
    mov si, msg_right_up
    call puts
    ret

down_arrow:
    cmp byte [key_released], 1
    je down_released

    mov si, msg_down_down
    call puts
    ret

down_released:
    mov si, msg_down_up
    call puts
    ret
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
; Circular buffer
buffer times 16 db 0
head db 0
tail db 0

; Keyboard parser state

; Keyboard parser state
extended db 0
key_released db 0

; Event messages
msg_a_down db 'A+ ', 0
msg_a_up db 'A- ', 0

msg_left_down db 'L+ ', 0
msg_left_up db 'L- ', 0

msg_b_down db 'B+ ', 0
msg_b_up db 'B- ', 0

msg_up_down db 'U+ ', 0
msg_up_up db 'U- ', 0

msg_right_down db 'R+ ', 0
msg_right_up db 'R- ', 0

msg_down_down db 'D+ ', 0
msg_down_up db 'D- ', 0
times 510-($-$$) db 0
dw 0xAA55
