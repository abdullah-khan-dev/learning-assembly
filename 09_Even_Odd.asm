.model small
.stack 100h

.data
    msg1       db 'Enter a signed number (-9 to 9): $'
    evenMsg    db 13,10,'Number is EVEN $'
    oddMsg     db 13,10,'Number is ODD $'
    zeroMsg    db 13,10,'Zero is neither even nor odd $'
    invalidMsg db 13,10,'Invalid input! Please enter a numeric value.$'

    num        db ?

.code
main proc

                 mov ax,@data
                 mov ds,ax

                 ; Ask user for input
                 mov ah,09h
                 lea dx,msg1
                 int 21h

                 ; Read first character
                 mov ah,01h
                 int 21h
                 mov bl,al

                 ; Check for minus sign
                 cmp bl,'-'
                 jne check_digit

                 ; Read digit after minus
                 mov ah,01h
                 int 21h
                 mov bl,al

    check_digit:
                 cmp bl,'0'
                 jl  invalid

                 cmp bl,'9'
                 jg  invalid

                 ; Convert ASCII to number
                 sub bl,30h
                 mov num,bl

                 ; Check if zero
                 cmp num,0
                 je  zero_case

                 ; Check even or odd
                 mov al,num
                 and al,1

                 cmp al,0
                 je  even_case
                 jne odd_case

    even_case:
                 mov ah,09h
                 lea dx,evenMsg
                 int 21h
                 jmp exit

    odd_case:
                 mov ah,09h
                 lea dx,oddMsg
                 int 21h
                 jmp exit

    zero_case:
                 mov ah,09h
                 lea dx,zeroMsg
                 int 21h
                 jmp exit

    invalid:
                 mov ah,09h
                 lea dx,invalidMsg
                 int 21h

    exit:
                 mov ah,4ch
                 int 21h

main endp
end main