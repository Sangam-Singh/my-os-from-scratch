bits 16
org 0x7c00

start:
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00

    mov si, message
    call print_string

    ; Record starting BIOS timer ticks
    mov ah, 00h
    int 1Ah
    mov [start_ticks], dx

wait_timer:
    mov ah, 00h
    int 1Ah

    mov ax, dx
    sub ax, [start_ticks]
    cmp ax, 91
    jb wait_timer

    mov si, reading_msg
    call print_string

read_keys:
    ; Check whether a key is available
    mov ah, 01h
    int 16h
    jz finished

    ; Consume one key
    mov ah, 00h
    int 16h

    ; Display scan code
    push ax
    mov si, scan_msg
    call print_string
    pop ax

    push ax
    mov al, ah
    call print_hex
    pop ax

    ; Display ASCII code
    push ax
    mov si, ascii_msg
    call print_string
    pop ax

    call print_hex

    mov al, 13
    call putc
    mov al, 10
    call putc

    jmp read_keys

finished:
    mov si, done_msg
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

message db 'Type MANY keys quickly during the next 5 seconds!', 13, 10, 0
reading_msg db 13, 10, 'Reading buffered keys...', 13, 10, 0
scan_msg db 'Scan: 0x', 0
ascii_msg db ' ASCII: 0x', 0
done_msg db 13, 10, 'No more buffered keys. Test complete!', 0

start_ticks dw 0

times 510-($-$$) db 0
dw 0xAA55
