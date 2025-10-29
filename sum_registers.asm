; x86汇编程序：使用寄存器计算和
section .data
    result db 0          ; 存储结果的变量

section .text
    global _start

_start:
    ; 将值加载到寄存器中
    mov eax, 10          ; 将10放入EAX寄存器
    mov ebx, 20          ; 将20放入EBX寄存器
    
    ; 执行加法运算
    add eax, ebx         ; EAX = EAX + EBX (结果为30)
    
    ; 将结果存储到内存
    mov [result], eax    ; 将EAX的值存储到result变量
    
    ; 程序退出
    mov eax, 1           ; 系统调用号 (sys_exit)
    mov ebx, 0           ; 退出状态
    int 0x80             ; 调用内核