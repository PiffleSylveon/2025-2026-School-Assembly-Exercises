; multi-segment executable file template.

data segment
    ; add your data here!
         msg1 DB 'Digita i caratteri (Premi ESC per uscire):'    msg1 DB 'Digita i caratteri (Premi ESC per uscire):', 0Dh, 0Ah, 
    pkey db "press any key...$"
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

    ; add your code here
    LEA DX, msg1
    MOV AH, 09h
    INT 21h

CICLO_LETTURA:
    MOV AH, 08h
    INT 21h
    CMP AL, 27
    JE  END  

   
    CMP AL, 'a'
    JL  STAMPA      
    CMP AL, 'z'
    JG  STAMPA      
    
    SUB AL, 32     

STAMPA:
    
    MOV DL, AL      
    MOV AH, 02h     
    INT 21h

 
    JMP CICLO_LETTURA

END:      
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
