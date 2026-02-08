 .model small
 .stack 100h
 .data
 str1 db 'Our Series is 2+4+6+8+....+n $' 
 str2 db 'Enter n for sum till nth place: $' 
 str3 db 'Ans is: $'
 n db ?
 total db ? 
    string db 2 dup(' ')
 .code
 
 main proc
    mov ax,@data
    mov ds,ax
    ;ah,9 used for string output
    mov ah,9
    lea dx,str1
    int 21h  
    ;print new line
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    

    
    
    mov CL,10
    mov al,0
    mov bl,2
    
    sum:
    add al,bl
    add bl,2
    mov ans,al
    loop sum
     
   
    
   
   
    
    
    ;for exit
    mov ah,4ch
    int 21h
    main endp
 end main
    