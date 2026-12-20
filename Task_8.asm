
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

ORG 100h

MOV AH, 00H
MOV AL, 13H
INT 10H

MOV CX, 50
MOV DX, 80
MOV BX, 100
H_LOOP:
    MOV AH, 0CH
    MOV AL, 04H
    MOV BH, 00H
    INT 10H
    INC CX
    DEC BX
    JNZ H_LOOP

MOV CX, 160
MOV DX, 50
MOV BX, 100
V_LOOP:
    MOV AH, 0CH
    MOV AL, 04H
    MOV BH, 00H
    INT 10H
    INC DX
    DEC BX
    JNZ V_LOOP

MOV AH, 00H
INT 16H

RET