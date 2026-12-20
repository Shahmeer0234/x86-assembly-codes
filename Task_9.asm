
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt


ORG 100h

MOV AH, 00H
MOV AL, 13H
INT 10H

MOV AH, 0CH
MOV AL, 04H
MOV BH, 00H
MOV CX, 200
MOV DX, 100
INT 10H

MOV AH, 00H
INT 16H

RET