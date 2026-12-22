
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt


ORG 100h

MOV AH, 00H
MOV AL, 13H
INT 10H

MOV DX, 85
MOV SI, 4

TRAIL_LINES:
    MOV CX, 60
    MOV BX, 60

LINE_LOOP:
    MOV AH, 0CH
    MOV AL, 0AH
    MOV BH, 00H
    INT 10H
    INC CX
    DEC BX
    JNZ LINE_LOOP

    ADD DX, 10
    DEC SI
    JNZ TRAIL_LINES

MOV DI, 75
MOV BP, 1
MOV WORD PTR [ROW_COUNT], 25

TRI_TOP:
    MOV CX, 120
    MOV BX, BP
    MOV DX, DI

TOP_PIXEL:
    MOV AH, 0CH
    MOV AL, 0AH
    MOV BH, 00H
    INT 10H
    INC CX
    DEC BX
    JNZ TOP_PIXEL

    INC DI
    INC BP
    DEC WORD PTR [ROW_COUNT]
    JNZ TRI_TOP

MOV BP, 25
MOV WORD PTR [ROW_COUNT], 25

TRI_BOT:
    MOV CX, 120
    MOV BX, BP
    MOV DX, DI

BOT_PIXEL:
    MOV AH, 0CH
    MOV AL, 0AH
    MOV BH, 00H
    INT 10H
    INC CX
    DEC BX
    JNZ BOT_PIXEL

    INC DI
    DEC BP
    DEC WORD PTR [ROW_COUNT]
    JNZ TRI_BOT

MOV AH, 00H
INT 16H

RET

ROW_COUNT DW 0