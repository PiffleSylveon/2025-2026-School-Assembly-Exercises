data segment
    pkey db 10,13, "...press any key...$"
    msg1 db 10,13, "inserire un numero$"
    msg2 db 10,13, "inserire un altro numero$"
    errmsg db 10,13, "errore devi inserire un numero$"
    num1 db ?
    num2 db ?
    somma db 0, 10,13, "$"
    msg3 db 10,13, "il numero e'...$" 
ends

stack segment
    dw   128  dup(0)
ends

code segment 
    
jmp start

leggi proc
    mov ah, 9
    int 21h 
    mov ah, 1
    int 21h   
    ret
leggi endp
    
start:
    mov ax, data
    mov ds, ax
    mov es, ax

ingresso1:
    lea dx, msg1
    call leggi
    sub al, '0'
    cmp al, 0
    jl err
    cmp al, 9
    jg err
    mov num1, al
    jmp ingresso2 

err:
    lea dx, errmsg
    mov ah, 9
    int 21h
    jmp ingresso1
    
ingresso2:
    lea dx, msg2
    mov ah, 9
    int 21h
    mov ah,1
    int 21h
    sub al, '0'
    cmp al, 0
    jl err
    cmp al, 9
    jg err
    mov num2,al
      
som:
    mov al, num1
    add al, num2
    mov bl, al

    lea dx, msg3
    mov ah, 9
    int 21h

    mov al, bl
    mov ah, 0
    mov dl, 10
    div dl
    
    mov bx, ax
    
    mov dl, bl
    add dl, '0'
    mov ah, 2
    int 21h
    
    mov dl, bh
    add dl, '0'
    mov ah, 2
    int 21h 
            
    lea dx, pkey
    mov ah, 9
    int 21h        
    
    mov ah, 1
    int 21h
    
    mov ax, 4c00h 
    int 21h    
ends

end start