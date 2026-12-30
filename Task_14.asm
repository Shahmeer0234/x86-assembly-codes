
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt


.model small
.stack 100h
.data
    msg1 db "Welcome to COAL Lab", 0dh, 0ah, "$"
    prompt db "Enter your name: $"
    greet db "Hello, $"
    buf db 40, 0, 40 dup("$")
    box_top db "+----------------------------------------+$"
    box_title db "|          Student Information           |$"
    box_mid db "|   Welcome to COAL Lab! Have a great!   |$"
    box_bot db "+----------------------------------------+$"
.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    lea dx, msg1
    int 21h

    lea dx, prompt
    int 21h

    mov ah, 0ah
    lea dx, buf
    int 21h

    mov bl, buf+1
    mov bh, 0
    mov byte ptr [buf+2+bx], "$"

    mov ah, 02h
    mov bh, 00h
    mov dh, 5
    mov dl, 10
    int 10h

    mov ah, 09h
    lea dx, greet
    int 21h

    lea dx, buf+2
    int 21h

    mov ah, 02h
    mov bh, 00h
    mov dh, 10
    mov dl, 10
    int 10h
    mov ah, 09h
    lea dx, box_top
    int 21h

    mov ah, 02h
    mov dh, 11
    mov dl, 10
    int 10h
    mov ah, 09h
    lea dx, box_title
    int 21h

    mov ah, 02h
    mov dh, 12
    mov dl, 10
    int 10h
    mov ah, 09h
    lea dx, box_mid
    int 21h

    mov ah, 02h
    mov dh, 13
    mov dl, 10
    int 10h
    mov ah, 09h
    lea dx, box_bot
    int 21h

    mov ah, 4ch
    int 21h
main endp
end main