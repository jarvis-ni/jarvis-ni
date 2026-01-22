[BITS 16]
[ORG 0x7C00]

start:
    ; Set up segments
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00

    ; Print loading message
    mov si, loading_msg
    call print_string

    ; Load kernel from disk
    mov ah, 0x02        ; Read sectors
    mov al, 0x01        ; Number of sectors to read
    mov ch, 0x00        ; Cylinder
    mov cl, 0x02        ; Sector (1-based)
    mov dh, 0x00        ; Head
    mov bx, 0x1000      ; Buffer address
    mov es, bx
    xor bx, bx
    int 0x13

    jc disk_error

    ; Jump to kernel
    jmp 0x1000:0x0000

disk_error:
    mov si, disk_error_msg
    call print_string
    hlt

print_string:
    lodsb
    or al, al
    jz done
    mov ah, 0x0E
    int 0x10
    jmp print_string
done:
    ret

loading_msg db 'Loading Pandian OS...', 0x0D, 0x0A, 0
disk_error_msg db 'Disk read error!', 0x0D, 0x0A, 0

; Pad to 512 bytes and add boot signature
times 510 - ($ - $$) db 0
dw 0xAA55