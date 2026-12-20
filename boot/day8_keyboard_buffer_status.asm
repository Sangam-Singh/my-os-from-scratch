
bits 16
org 0x7c00

start:
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    mov si, message
    call print_string

check_key:
    mov ah, 0x01
    int 0x16

    jz no_key

    mov ah, 0x00
    int 0x16

    cmp al, 27
    je exit

    mov ah, 0x0E
    int 0x10

    jmp check_key

no_key:
    jmp check_key

exit:
    mov si, exit_message
    call print_string

hang:
    jmp hang

print_string:
    lodsb
    cmp al, 0
    je done
    mov ah, 0x0E
    int 0x10
    jmp print_string

done:
    ret

message db 'Press keys. ESC to exit.', 13, 10, 0
exit_message db 13, 10, 'Exiting...', 0

times 510-($-$$) db 0
dw 0xAA55
