; multi-segment executable file template.

data segment
    ; add your data here!
    pkey db 10,13,"press any key...$"     
    num db 200
    num1 db 150
    msg db "inserisci un carattere$"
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

    ;inizio programma      
     lea dx, msg
     mov ah, 9
     int 21h
     
     mov ah,1
     int 21h
     add al,48   ;sub al,'0'
     
     mov num1,al
     
        
    ;fine programma        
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
