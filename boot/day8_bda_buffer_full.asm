bits 16
org 0x7c00

start:
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    mov si, message
    call print_string

    ; Read starting BIOS timer ticks
    mov ah, 00h
    int 1Ah
    mov [start_ticks], dx

wait_timer:
    mov ah, 00h
    int 1Ah

    ; Wait approximately 5 seconds
    mov ax, dx
    sub ax, [start_ticks]
    cmp ax, 91
    jb wait_timer

    ; Read BDA keyboard pointers
    mov ax, 0x0040
    mov es, ax

    mov si, head_msg
    call print_string
    mov ax, [es:0x001A]
    call print_hex_word

    mov si, tail_msg
    call print_string
    mov ax, [es:0x001C]
    call print_hex_word

    mov si, exit_msg
    call print_string

hang:
    jmp hang

print_string:
    lodsb
    cmp al, 0
    je done
    call putc
    jmp print_string
done:
    ret

print_hex_word:
    push ax
    mov al, ah
    call print_hex
    pop ax
    call print_hex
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

putc:
    mov ah, 0x0E
    int 10h
    ret

message db 'Type many keys quickly during 5 seconds!', 13, 10, 0
head_msg db 'HEAD: 0x', 0
tail_msg db '  TAIL: 0x', 0
exit_msg db 13, 10, 'Inspection complete.', 0

start_ticks dw 0

times 510-($-$$) db 0
dw 0xAA55
