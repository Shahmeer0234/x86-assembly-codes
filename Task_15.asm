
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt


.model small
.stack 100h
.data
    m1 db "Message 1: Red Text$"
    m2 db "Message 2: Green Text$"
    m3 db "Message 3: Yellow Text$"
    m4 db "Message 4: Cyan Text$"
    date_lbl db "Date (DD/MM/YYYY): $"
    time_lbl db "Time (HH:MM:SS): $"
    slash db "/$"
    colon db ":$"
.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 02h
    mov bh, 0
    mov dh, 2
    mov dl, 5
    int 10h
    mov bl, 04h
    lea si, m1
    call print_colored

    mov ah, 02h
    mov dh, 4
    mov dl, 20
    int 10h
    mov bl, 02h
    lea si, m2
    call print_colored

    mov ah, 02h
    mov dh, 6
    mov dl, 5
    int 10h
    mov bl, 0eh
    lea si, m3
    call print_colored

    mov ah, 02h
    mov dh, 8
    mov dl, 5
    int 10h
    mov bl, 0bh
    lea si, m4
    call print_colored

    mov ah, 02h
    mov dh, 11
    mov dl, 5
    int 10h
    mov ah, 09h
    lea dx, date_lbl
    int 21h

    mov ah, 2ah
    int 21h
    push dx
    mov al, dl
    call print_num
    mov ah, 09h
    lea dx, slash
    int 21h
    pop dx
    mov al, dh
    call print_num
    mov ah, 09h
    lea dx, slash
    int 21h
    mov ax, cx
    call print_word

    mov ah, 02h
    mov dh, 13
    mov dl, 5
    int 10h
    mov ah, 09h
    lea dx, time_lbl
    int 21h

    mov ah, 2ch
    int 21h
    push dx
    push cx
    mov al, ch
    call print_num
    mov ah, 09h
    lea dx, colon
    int 21h
    pop cx
    mov al, cl
    call print_num
    mov ah, 09h
    lea dx, colon
    int 21h
    pop dx
    mov al, dh
    call print_num

    mov ah, 4ch
    int 21h
main endp

print_colored proc
    push ax
    push cx
pc_loop:
    mov al, [si]
    cmp al, "$"
    je pc_done
    mov ah, 09h
    mov bh, 0
    mov cx, 1
    int 10h
    inc si
    mov ah, 03h
    mov bh, 0
    int 10h
    inc dl
    mov ah, 02h
    int 10h
    jmp pc_loop
pc_done:
    pop cx
    pop ax
    ret
print_colored endp

print_num proc
    push ax
    push bx
    push dx
    mov ah, 0
    mov bl, 10
    div bl
    add al, "0"
    add ah, "0"
    mov dl, al
    push ax
    mov ah, 02h
    int 21h
    pop ax
    mov dl, ah
    mov ah, 02h
    int 21h
    pop dx
    pop bx
    pop ax
    ret
print_num endp

print_word proc
    push ax
    push bx
    push cx
    push dx
    mov cx, 0
    mov bx, 10
pw_div:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne pw_div
pw_out:
    pop dx
    add dl, "0"
    mov ah, 02h
    int 21h
    loop pw_out
    pop dx
    pop cx
    pop bx
    pop ax
    ret
print_word endp
end main