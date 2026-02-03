; multi-segment executable file template.

data segment
    ; add your data here!
    pkey db "press any key...$" 
    num1 db ?
    num2 db ?
    somma db 0, 10,13, "$"
    msg1 db 10,13, "inserire il primo numero: $"
    msg2 db 10,13, "inserire il secondo numero: $"
    msg3 db 10,13, "$"
ends

stack segment
    dw   128  dup(0)
ends

code segment
start:
; set segment registers:
    mov ax, data
    mov ds, ax
    mov es, ax

    ;inizia il mio codice
     ;add op1, op2
     lea dx, msg1
     mov ah, 9
     int 21h
     
     mov ah, 1
     int 21h
     
     sub al, '0'
     mov num1, al
     
     lea dx, msg2
     mov ah,9
     int 21h
     
     mov ah,1
     int 21h
     
     sub al, '0'
     mov num2,al
     
     add al,num1
     mov somma, al
     add somma, '0'
     
     lea dx, msg3
     mov ah,9
     int 21h
     
     lea dx, somma
     mov ah, 9
     int 21h

      
    ;fine del mio codice
            
    lea dx, pkey
    mov ah, 9
    int 21h        ; output string at ds:dx
    
    ; wait for any key....    
    mov ah, 1
    int 21h
    
    mov ax, 4c00h ; exit to operating system.
    int 21h    
ends

end start ; set entry point and stop the assembler.
