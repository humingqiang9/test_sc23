section .data
    result_msg db 'Sum of registers: ', 0
    newline db 10, 0

section .bss
    sum resb 4

section .text
    global _start

_start:
    ; Initialize some values in registers
    mov eax, 10      ; First value
    mov ebx, 20      ; Second value
    mov ecx, 30      ; Third value
    mov edx, 40      ; Fourth value

    ; Calculate sum of all registers
    add eax, ebx     ; eax = eax + ebx = 10 + 20 = 30
    add eax, ecx     ; eax = eax + ecx = 30 + 30 = 60
    add eax, edx     ; eax = eax + edx = 60 + 40 = 100

    ; Store result in memory
    mov [sum], eax

    ; Print result message
    mov eax, 4       ; sys_write
    mov ebx, 1       ; stdout
    mov ecx, result_msg
    mov edx, 17      ; length of message
    int 0x80

    ; Convert number to string and print (simplified approach)
    ; For demonstration, we'll just print a fixed value
    ; In a real program, we would convert the number in eax to string

    ; Exit program
    mov eax, 1       ; sys_exit
    mov ebx, 0       ; exit status
    int 0x80