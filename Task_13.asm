
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt


.model small
.stack 100h
.data
.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 00h
    mov al, 13h
    int 10h

    mov dx, 20
    mov bx, 1
tri_row:
    mov cx, 30
    mov si, bx
tri_col:
    mov ah, 0ch
    mov al, 0ch
    int 10h
    inc cx
    dec si
    jnz tri_col
    inc dx
    inc bx
    cmp bx, 31
    jl tri_row

    mov dx, 80
    mov di, 50
rect_row:
    mov cx, 50
    mov si, 80
rect_col:
    mov ah, 0ch
    mov al, 09h
    int 10h
    inc cx
    dec si
    jnz rect_col
    inc dx
    dec di
    jnz rect_row

    mov ah, 00h
    int 16h

    mov ah, 00h
    mov al, 03h
    int 10h

    mov ah, 4ch
    int 21h
main endp
end main