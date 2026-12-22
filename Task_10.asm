
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt



ORG 100h

JMP START

welcomeMsg DB 'Welcome!', 0DH, 0AH, '$'
promptMsg  DB 'Enter your name: $'
resultMsg  DB 0DH, 0AH, 'Hello, $'
crlf       DB 0DH, 0AH, '$'

userName   DB 50
           DB ?
           DB 50 DUP('$')

START:
    MOV AH, 09H
    LEA DX, welcomeMsg
    INT 21H

    MOV AH, 09H
    LEA DX, promptMsg
    INT 21H

    MOV AH, 0AH
    LEA DX, userName
    INT 21H

    MOV AH, 09H
    LEA DX, resultMsg
    INT 21H

    MOV BL, userName[1]
    MOV BH, 0
    MOV userName[BX+2], '$'

    LEA DX, userName[2]
    MOV AH, 09H
    INT 21H

    MOV AH, 09H
    LEA DX, crlf
    INT 21H

    MOV AH, 4CH
    INT 21H