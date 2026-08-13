; PROGRAM TO ADD TWO NUMBERS using ASCI 
.model small
.stack 100h
    .data
    .code
        main proc
        ;Enter first number 2
            mov ah , 01h
            int 21h
            sub al,42 ;ASCI value (50-48=2)
            mov bl,al

            mov dl,10 ; new line
            mov ah,02h
            int 21h

            mov dl,13 ; c return 
            mov ah,02h
            int 21h         
        ;Enter 2nd Number 3
            mov ah,01h
            int 21h
            sub al , 48 ; 48-51 = 3
            add bl,al    ; bl = bl + al

            add bl,48 ; ASCI value of 5 is 53 

            mov dl,10 ; new line
            mov ah,02h
            int 21h
            mov dl,13 ; c return 
            mov ah,02h
            int 21h

            mov dl,bl
            mov ah, 02h
            int 21h
        main endp
    end main
