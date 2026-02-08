.model small                
.stack 100h
.data
    str db "exercise$" 
    answer db 0
.code

main proc
    mov ax,@data
    mov ds,ax
   ;0th index of str into si 
   mov si, offset str
   start: 
   ;check if string end
   cmp [si],13
   je ended 
   mov bl,[si]
   ;go to next index of str 
   inc si 
   ;comapre with e
   cmp bl,101
   je calculation 
   
   jmp start
   
   calculation: 
   ;answer++
   add answer,1 
   jmp start
   
   ended: 
   mov bl,answer
   add bl,48
   mov ah,2
   mov dl,bl
   int 21h 
    mov ah,4ch
    int 21h
    main endp
end main
    