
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

    mov ah, 0ch
    mov al, 04h
    mov cx, 20
    mov dx, 20
    int 10h

    mov al, 02h
    mov cx, 80
    mov dx, 30
    int 10h

    mov al, 01h
    mov cx, 120
    mov dx, 20
    int 10h

    mov ah, 0ch
    mov al, 0eh
    mov cx, 40
    mov dx, 60
    mov bx, 80
h_loop:
    int 10h
    inc cx
    dec bx
    jnz h_loop

    mov ah, 0ch
    mov al, 0bh
    mov cx, 150
    mov dx, 40
    mov bx, 60
v_loop:
    int 10h
    inc dx
    dec bx
    jnz v_loop

    mov ah, 00h
    int 16h

    mov ah, 00h
    mov al, 03h
    int 10h

    mov ah, 4ch
    int 21h
main endp
end main