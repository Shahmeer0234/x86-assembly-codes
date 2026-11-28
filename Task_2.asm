
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.model small
.stack 100h
.data
    total dw ?
.code
main proc
    mov ax, @data
    mov ds, ax

    push 10
    push 20
    push 30
    call SumThree
    mov total, ax

    mov ax, 4c00h
    int 21h
main endp

SumThree proc
    push bp
    mov bp, sp

    mov ax, [bp+8]
    add ax, [bp+6]
    add ax, [bp+4]

    pop bp
    ret 6
SumThree endp
end main

ret