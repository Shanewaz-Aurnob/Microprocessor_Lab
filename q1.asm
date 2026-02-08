.MODEL SMALL
.DATA

.CODE
MAIN PROC
    MOV CX,5
    MOV AX,1 
    fact: MUL CX
    LOOP fact
    
    MOV DX,AX
    MOV AH,2
    INT 21H
    MAIN ENDP
END