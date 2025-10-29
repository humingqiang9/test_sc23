; x86 Assembly function to add two numbers
section .text
global add_numbers

; Function: add_numbers
; Parameters: Two integers passed in EAX and EBX registers
; Returns: Sum in EAX register
add_numbers:
    push ebp
    mov ebp, esp
    
    ; Add the two numbers (EAX contains first parameter, EBX contains second)
    add eax, ebx
    
    ; Restore stack frame and return
    mov esp, ebp
    pop ebp
    ret