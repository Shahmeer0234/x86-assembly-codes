
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

jmp start

source db 'ASSEMBLY$'
dest   db 9 dup(?)

start:
mov si, offset source
mov di, offset dest
mov cx, 9

copy_loop:
mov al, [si]
mov [di], al
inc si
inc di
loop copy_loop

ret