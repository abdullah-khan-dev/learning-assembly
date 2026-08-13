; include 'emu8086.inc'
.model small
.stack 100h
.data

.code
main proc
         mov ah , 01h ; Input character 
         int 21h 
          ;  print 'Enter your Character :'
         mov bl,al

         mov dl ,10 ;New line    
         mov ah , 02h
         int 21h

         mov dl,13 ; Carage return 
         mov ah , 02h
         int 21h

         mov dl,bl
         mov ah,02h
         int 21h
main endp
end main  
