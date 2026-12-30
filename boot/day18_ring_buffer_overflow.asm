
bits 16
org 0x7C00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7C00

    mov si, message
    call print_string

    mov byte [head], 0
    mov byte [tail], 0
    mov byte [dropped_events], 0

    ; Fill 15 usable entries
    mov cx, 15
    mov al, 'A'

fill_buffer:
    call enqueue
    inc al
    loop fill_buffer

    ; Attempt 16th insertion
    mov al, 'Z'
    call enqueue

    ; Check dropped counter
    cmp byte [dropped_events], 1
    jne test_failed

    mov si, msg_overflow
    call print_string

    ; Verify original events A through O
    mov cx, 15
    mov bl, 'A'

verify_buffer:
    call dequeue

    cmp al, bl
    jne test_failed

    inc bl
    loop verify_buffer

    ; Check buffer is empty
    mov al, [head]
    cmp al, [tail]
    jne test_failed

    ; Check dropped counter again
    cmp byte [dropped_events], 1
    jne test_failed

    mov si, msg_pass
    call print_string
    jmp halt

test_failed:
    mov si, msg_fail
    call print_string

halt:
    cli
    hlt
    jmp halt

; --------------------------------
; Enqueue
; Input: AL = event
; --------------------------------
enqueue:
    push bx

    xor bx, bx
    mov bl, [tail]

    mov dl, bl
    inc dl
    and dl, 0x0F

    cmp dl, [head]
    je .full

    mov [buffer+bx], al
    mov [tail], dl
    jmp .done

.full:
    inc byte [dropped_events]

.done:
    pop bx
    ret

; --------------------------------
; Dequeue
; Output: AL = event
; Preserves BX
; --------------------------------
dequeue:
    push bx

    xor bx, bx
    mov bl, [head]

    cmp bl, [tail]
    je .empty

    mov al, [buffer+bx]

    inc bl
    and bl, 0x0F
    mov [head], bl

    pop bx
    ret

.empty:
    mov al, 0
    pop bx
    ret

; --------------------------------
; Print string
; --------------------------------
print_string:
    lodsb
    test al, al
    jz .done

    mov ah, 0x0E
    mov bh, 0
    int 0x10

    jmp print_string

.done:
    ret

message db 'Day 18: Ring Buffer Test',13,10,0
msg_overflow db 'Overflow detected correctly.',13,10,0
msg_pass db 'ALL TESTS PASSED!',13,10,0
msg_fail db 'TEST FAILED!',13,10,0

buffer times 16 db 0
head db 0
tail db 0
dropped_events db 0

times 510-($-$$) db 0
dw 0xAA55

