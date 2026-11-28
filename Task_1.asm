
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.model small
.stack 100h
.data
    result dw ?
.code
main proc
    mov ax, @data
    mov ds, ax

    mov ax, 25
    mov bx, 10
    call SubNums
    mov result, ax

    mov ax, 4c00h
    int 21h
main endp

SubNums proc
    sub ax, bx
    ret
SubNums endp
end main

ret