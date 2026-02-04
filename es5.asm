; multi-segment executable file template.

data segment
    ; add your data here!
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
; procedure

leggi proc

   
    mov ah, 9
    int 21h 
    
     mov ah, 1
     int 21h   
     ret
leggi endp
    






    
start:
; set segment registers:
    mov ax, data
    mov ds, ax
    mov es, ax

    ; add your code here 
    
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
     add al,num1
     mov somma, al
     add somma, '0'
     
     
    lea dx, msg3
     mov ah,9
     int 21h
     
     
     
     ; inizio divisione
     mov al, somma   
     sub al,'0'
     mov ah, 0
     
     mov dl, 10
     
     div dl
     
     
     push ax
     
     mov ah, al
     mov al, 0
     
     div dl
     
     push ax
     
     
     pop ax 
     
     
     mov dl,ah
     mov ah, 2
     int 21h
     
     pop ax 
     
     mov dl, ah 
     add dl,0'
     mov ah, 2
     int 21h 
     
     
    ;end of code
            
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
