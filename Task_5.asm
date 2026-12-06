
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

jmp start

marks       dw 5, 6, 9, 3, 4, 10
first_mark  dw 0
third_mark  dw 0
sum_all     dw 0
sum_first3  dw 0
sum_last2   dw 0
lowest      dw 0

start:
mov ax, [marks]
mov [first_mark], ax

mov bx, [marks + 4]
mov [third_mark], bx

mov cx, 6
mov si, 0
mov ax, 0

sum_loop:
add ax, [marks + si]
add si, 2
loop sum_loop
mov [sum_all], ax

mov cx, [marks]
add cx, [marks + 2]
add cx, [marks + 4]
mov [sum_first3], cx

mov dx, [marks + 8]
add dx, [marks + 10]
mov [sum_last2], dx

mov cx, 5
mov si, 2
mov ax, [marks]

find_lowest:
mov bx, [marks + si]
cmp bx, ax
jge skip_update
mov ax, bx

skip_update:
add si, 2
loop find_lowest
mov [lowest], ax

ret