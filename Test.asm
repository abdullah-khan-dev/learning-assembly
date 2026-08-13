; MULTIPY TWO NUMBERS 
.model small
.stack 100h
.data
.code
main proc
         mov ah , 01h
         int 21h
         mov bl,al
         sub bl,48

         mov dl,10       ; new line
         mov ah,02h
         int 21h

         mov dl,13       ; c return
         mov ah,02h
         int 21h

         mov ah , 01h
         int 21h
         sub al,48

         mul bl ; al = al*bl   2*3
         mov bl,al     
         add bl,48

        ;  mov dl,10       ; new line
        ;  mov ah,02h
        ;  int 21h
        ;  mov dl,13       ; c return
        ;  mov ah,02h
        ;  int 21h
         
         mov dl,bl
         mov ah,02h
         int 21h

main endp
    end main
