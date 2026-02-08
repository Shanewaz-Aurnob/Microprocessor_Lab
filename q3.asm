.model small 
.stack 100h
.data
    msg db  "Enter a String : $" 
    msg2 db "Reversed String is : $"

.code
main proc
    mov ax,@data
    mov ds,ax
    
    mov ah,9
    lea dx,msg
    int 21h 
    
   
    xor cx,cx 
    
    input:
    mov ah,1 
    int 21h
    cmp al,0dh
    je exit_input
    push ax
    inc cx
    jmp input
    
    exit_input:
    ;print new line
    mov ah,2
    mov dl,0ah
    int 21h
    mov dl,0dh
    int 21h 
    ;print another message
    mov ah,9
    lea dx,msg2
    int 21h
    ;Reverse output
      
    output:
    mov ah,2 
    pop dx
    int 21h 
    loop output
    
    mov ah,4ch
    int 21h
    main endp
end main