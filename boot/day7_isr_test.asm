
bits 16
org 0x7C00

start:
    jmp 0x0000:main

main:
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7C00

    ; Install our custom ISR at INT 60h
    mov word [0x0180], isr
    mov word [0x0182], 0x0000

    mov si, msg1
    call print

    ; Trigger software interrupt
    int 0x60

    ; Display result after ISR returns
    mov si, msg2
    call print

    jmp $

; Custom Interrupt Service Routine
isr:
    mov byte [isr_called], 1
    iret

print:
    mov ah, 0x0E

.next:
    lodsb
    test al, al
    jz .done
    int 0x10
    jmp .next

.done:
    ret

msg1 db 'Calling custom ISR...', 13, 10, 0
msg2 db 'ISR executed successfully!', 13, 10, 0

isr_called db 0

times 510-($-$$) db 0
dw 0xAA55
