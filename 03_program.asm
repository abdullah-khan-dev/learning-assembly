.model small
.stack 100h
.data
    n    db ?    ; variable
.code
main proc
         mov ax , @data
         mov ah,01h        ; Input char
         int 21h
         mov n,al ;store input in "n" variable 

         mov dl,10
         mov ah,02h
         int 21h

         mov dl,13
         mov ah,02h
         int 21h

         mov dl,n
         mov ah , 02h
         int 21h
main endp
end main
