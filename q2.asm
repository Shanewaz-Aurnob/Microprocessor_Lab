.MODEL SMALL
.STACK 100h
.DATA
    STR DB "Computer Science and Engineering$"
    
.CODE 
    MAIN PROC
    MOV AX,@DATA
    MOV DS,AX
    
    MOV AH,9
    LEA DX,STR
    INT 21H
    
    MOV AH,4CH
    INT 21H
    MAIN ENDP
END MAIN