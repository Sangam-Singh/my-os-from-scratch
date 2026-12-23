bits 16
org 0x7c00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    ; Install IRQ1 handler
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

    xor bx, bx
    mov bl, [head]
    mov al, [buffer + bx]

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
    je buffer_full

    xor bh, bh
    mov [buffer + bx], al
    mov [tail], dl

buffer_full:
    mov al, 0x20
    out 0x20, al

    pop ds
    popa
    iret

; --------------------------------
; Scan Code Parser
; --------------------------------
process_scan_code:

    cmp al, 0xE0
    jne check_extended

    mov byte [extended], 1
    ret

check_extended:
    cmp byte [extended], 1
    jne normal_key

    cmp al, 0xE0
    je prefix_done

    mov byte [extended], 0

    mov byte [key_released], 0
    test al, 0x80
    jz extended_make

    mov byte [key_released], 1

extended_make:
    and al, 0x7F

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

    test al, 0x80
    jz normal_make

    mov byte [key_released], 1

normal_make:
    and al, 0x7F

    cmp al, 0x1E
    je key_a

    cmp al, 0x30
    je key_b

    ret

; --------------------------------
; Key Event Mapping
; --------------------------------
key_a:
    mov bl, 00000001b
    mov si, msg_a_down
    mov di, msg_a_up
    jmp update_key

key_b:
    mov bl, 00000010b
    mov si, msg_b_down
    mov di, msg_b_up
    jmp update_key

up_arrow:
    mov bl, 00000100b
    mov si, msg_up_down
    mov di, msg_up_up
    jmp update_key

down_arrow:
    mov bl, 00001000b
    mov si, msg_down_down
    mov di, msg_down_up
    jmp update_key

left_arrow:
    mov bl, 00010000b
    mov si, msg_left_down
    mov di, msg_left_up
    jmp update_key

right_arrow:
    mov bl, 00100000b
    mov si, msg_right_down
    mov di, msg_right_up
    jmp update_key

; --------------------------------
; Update Keyboard State
; --------------------------------
update_key:
    cmp byte [key_released], 1
    je release_key

    ; Set bit
    or byte [key_state], bl
    jmp display_event

release_key:
    ; Clear bit
    not bl
    and byte [key_state], bl

    mov si, di

display_event:
    call puts
    call print_state
    ret

; --------------------------------
; Display Keyboard State
; --------------------------------
print_state:
    push ax
    push bx

    mov al, '['
    call putc

    mov al, [key_state]
    call print_hex

    mov al, ']'
    call putc

    mov al, 13
    call putc

    mov al, 10
    call putc

    pop bx
    pop ax
    ret

; --------------------------------
; Print Hexadecimal
; --------------------------------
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

; --------------------------------
; Display Routines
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

; --------------------------------
; Data
; --------------------------------
message db 'Day 11 Keyboard State Test', 13, 10
        db 'Press and release keys:', 13, 10, 0

buffer times 16 db 0
head db 0
tail db 0

extended db 0
key_released db 0

; Keyboard state bitmap
key_state db 0

msg_a_down db 'A+ ', 0
msg_a_up db 'A- ', 0

msg_b_down db 'B+ ', 0
msg_b_up db 'B- ', 0

msg_up_down db 'U+ ', 0
msg_up_up db 'U- ', 0

msg_down_down db 'D+ ', 0
msg_down_up db 'D- ', 0

msg_left_down db 'L+ ', 0
msg_left_up db 'L- ', 0

msg_right_down db 'R+ ', 0
msg_right_up db 'R- ', 0

times 510-($-$$) db 0
dw 0xAA55
