.model small
.stack 100h

.data
msg1 db 'Pushing numbers into stack...',13,10,'$'
msg2 db 'Popping numbers from stack (LIFO order):',13,10,'$'
newline db 13,10,'$'

.code
main proc

    mov ax, @data
    mov ds, ax

    ; Display message
    mov ah, 09h
    lea dx, msg1
    int 21h

    ; ---- PUSH values into stack ----
    mov ax, 5
    push ax

    mov ax, 10
    push ax

    mov ax, 15
    push ax

    mov ax, 20
    push ax

    ; Display second message
    mov ah, 09h
    lea dx, msg2
    int 21h

    ; ---- POP values from stack (LIFO) ----
    pop ax
    call display_number

    pop ax
    call display_number

    pop ax
    call display_number

    pop ax
    call display_number

    ; Exit program
    mov ah, 4ch
    int 21h

main endp

; ----- Procedure to display number -----
display_number proc
    add ax, 30h      ; convert to ASCII
    mov dl, al
    mov ah, 02h
    int 21h

    ; print new line
    mov ah, 09h
    lea dx, newline
    int 21h

    ret
display_number endp

end main