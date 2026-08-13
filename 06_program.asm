; include 'emu8086.inc'
.model small
.stack 100h
.data
.code
    main proc
     mov cx ,10
        mov bl,[1]
     start:
        ;  mov dl,'A'
        mov dl,bl
         mov ah , 02h
         int 21h
        inc bl
    loop  start

    main endp
end main