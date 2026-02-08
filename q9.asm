;Check Vowel

.model small                
.stack 100h
.data
    str db 100 dup('$') 
    ans db 0
.code

main proc
    mov ax,@data
    mov ds,ax
    
    mov si, offset str
    input:
    mov ah,1
    int 21h  
    cmp al,13
    je exit
    mov [si],al
    inc si
    jmp input 
    
    exit:
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
    mov si, offset str
   start: 
   cmp [si],13
   je ended 
   mov bl,[si] 
   inc si 
   
   cmp bl,'A'  ;A
   je calculation
   cmp bl,'E'  ;E
   je calculation
   cmp bl,'I'  ;I
   je calculation
   cmp bl,'O'  ;O
   je calculation
   cmp bl,'U'  ;U
   je calculation
   
   cmp bl,'a'  ;a
   je calculation
   cmp bl,'e'  ;e
   je calculation
   cmp bl,'i'  ;i
   je calculation
   cmp bl,'o'  ;O
   je calculation
   cmp bl,'u'  ;u
   je calculation 
   
   called:
   jmp start
   
   calculation:
   add ans,1 
   jmp called
   
   ended:  
    
    
    mov ah,4ch
    int 21h
    main endp
end main