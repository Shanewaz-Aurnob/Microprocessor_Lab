.MODEL SMALL
.STACK 100H
.DATA
    A DB 100
    STR DB "AURNOB$"
    CHAR DB 'A'
    NUM1 DB ?
    NUM2 DB ?


.CODE 
  
  


MAIN PROC 
    
  MOV AX, @DATA
  MOV DS, AX
   ;ASCII
  MOV AH,2
  MOV DL, A
  INT 21H 
  
  ;NEW LINE
  MOV AH,2
  MOV DL, 0AH
  INT 21H
  MOV DL,0DH
  INT 21H
  
  ;STRING
  MOV AH,9
  LEA DX, STR
  INT 21H  
  
  
  ;NEW LINE
  MOV AH,2
  MOV DL, 0AH
  INT 21H
  MOV DL,0DH
  INT 21H
    
  ;INPUT NUM1
  MOV AH,1
  INT 21H
  SUB AL,48
  MOV NUM1,AL 
              
   ;NEW LINE           
   MOV AH,2
  MOV DL, 0AH
  INT 21H
  MOV DL,0DH
  INT 21H
  
   ;INPUT NUM2
  MOV AH,1
  INT 21H
  SUB AL,48
  MOV NUM2,AL
   ;NEW LINE           
   MOV AH,2
  MOV DL, 0AH
  INT 21H
  MOV DL,0DH
  INT 21H
  
  
  MOV BH,NUM1
  ADD BH,NUM2
  ADD BH,48
  
  ;PRINT
  MOV AH,2
  MOV DL,BH
  INT 21H 
  
  
  
   
    
    
    
    
    
    MOV AH,4CH
    INT 21H
    MAIN ENDP
END MAIN