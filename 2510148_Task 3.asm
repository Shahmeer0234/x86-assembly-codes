
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.STACK 100H

.DATA
    M1 DB 'ADD Done! ', 0DH, 0AH, '$'
    M2 DB 'AND Result is: $'


PRINT_MSG MACRO MSG
    MOV AH, 09H
    LEA DX, MSG
    INT 21H
ENDM

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

 
    MOV AL, 2
    ADD AL, 3
    PRINT_MSG M1  

  
    MOV AL, 5     
    AND AL, 3  
    ADD AL, 30H    
    MOV BL, AL        

   
    PRINT_MSG M2

   
    MOV DL, BL
    MOV AH, 02H
    INT 21H

    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN

ret




