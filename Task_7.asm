
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h


.MODEL SMALL
.STACK 100h

.CODE
MAIN PROC

    MOV DX, OFFSET menu
    MOV AH, 09h
    INT 21h

    MOV DL, 0Dh
    MOV AH, 02h
    INT 21h
    MOV DL, 0Ah
    MOV AH, 02h
    INT 21h

    MOV DX, OFFSET m1
    MOV AH, 09h
    INT 21h

    MOV DL, 0Dh
    MOV AH, 02h
    INT 21h
    MOV DL, 0Ah
    MOV AH, 02h
    INT 21h

    MOV DX, OFFSET m2
    MOV AH, 09h
    INT 21h

    MOV DL, 0Dh
    MOV AH, 02h
    INT 21h
    MOV DL, 0Ah
    MOV AH, 02h
    INT 21h

    MOV DX, OFFSET m3
    MOV AH, 09h
    INT 21h

    MOV DL, 0Dh
    MOV AH, 02h
    INT 21h
    MOV DL, 0Ah
    MOV AH, 02h
    INT 21h

    MOV DX, OFFSET m4
    MOV AH, 09h
    INT 21h

    MOV DL, 0Dh
    MOV AH, 02h
    INT 21h
    MOV DL, 0Ah
    MOV AH, 02h
    INT 21h

    MOV DX, OFFSET m5
    MOV AH, 09h
    INT 21h

    MOV DL, 0Dh
    MOV AH, 02h
    INT 21h
    MOV DL, 0Ah
    MOV AH, 02h
    INT 21h

    MOV DX, OFFSET m6
    MOV AH, 09h
    INT 21h

    MOV AH, 01h
    INT 21h
    
    CMP AL, '1'
    JE STAGE2
    CMP AL, '2'
    JE HIDDEN
    CMP AL, '3'
    JE DIRECT
    CMP AL, '4'
    JE INDIRECT
    CMP AL, '5'
    JE QUIT

STAGE2:
    MOV DL, 0Dh
    MOV AH, 02h
    INT 21h
    MOV DL, 0Ah
    MOV AH, 02h
    INT 21h

    MOV DX, OFFSET p1
    MOV AH, 09h
    INT 21h

    MOV AH, 01h
    INT 21h
    SUB AL, 30h
    MOV BL, AL       

    MOV DL, 0Dh
    MOV AH, 02h
    INT 21h
    MOV DL, 0Ah
    MOV AH, 02h
    INT 21h

    MOV DX, OFFSET p2
    MOV AH, 09h
    INT 21h

    MOV AH, 01h
    INT 21h
    SUB AL, 30h      
    
    ADD AL, BL       
    MOV CL, AL    

    MOV DL, 0Dh
    MOV AH, 02h
    INT 21h
    MOV DL, 0Ah
    MOV AH, 02h
    INT 21h

    MOV DX, OFFSET res
    MOV AH, 09h
    INT 21h

    MOV AL, CL       
    
   
    CMP AL, 10
    JB PRINT_SINGLE

  
    MOV AH, 0
    MOV BL, 10
    DIV BL            
    
    MOV BH, AH        
    MOV DL, AL        
    ADD DL, 30h       
    MOV AH, 02h
    INT 21h           
    
    MOV DL, BH        
    ADD DL, 30h       
    MOV AH, 02h
    INT 21h           
    JMP QUIT

PRINT_SINGLE:
    MOV DL, AL
    ADD DL, 30h
    MOV AH, 02h
    INT 21h
    JMP QUIT

HIDDEN:
    MOV AH, 08h
    INT 21h
    JMP QUIT

DIRECT:
    IN AL, 05h
    MOV BL, AL
    OUT 06h, AL
    JMP QUIT

INDIRECT:
    MOV DX, 0067h
    IN AL, DX
    MOV BL, AL
    XOR AL, 0Fh
    MOV DX, 0068h
    OUT DX, AL
    JMP QUIT

QUIT:
    MOV AX, 4C00h
    INT 21h

MAIN ENDP

menu DB 'I/O CONTROL CONSOLE$'
m1   DB '1. Add two digits$'
m2   DB '2. Read hidden character$'
m3   DB '3. Direct port test$'
m4   DB '4. Indirect port test$'
m5   DB '5. Exit$'
m6   DB 'Enter your choice: $'

p1   DB 'Enter first digit: $'
p2   DB 'Enter second digit: $'
res  DB 'Sum=$'

END MAIN

ret