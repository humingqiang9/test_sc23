; x86汇编代码示例：计算寄存器之和
; 32位Intel x86汇编语法（AT&T或Intel语法）

section .data
    ; 数据段

section .bss
    ; 未初始化数据

section .text
    global _start

_start:
    ; 示例：计算几个值的和并保存到寄存器中
    
    ; 清空寄存器
    xor eax, eax        ; EAX = 0
    
    ; 加载第一个值
    mov ebx, 10         ; EBX = 10
    add eax, ebx        ; EAX = EAX + EBX = 10
    
    ; 加载第二个值
    mov ebx, 20         ; EBX = 20
    add eax, ebx        ; EAX = EAX + EBX = 30
    
    ; 加载第三个值
    mov ebx, 30         ; EBX = 30
    add eax, ebx        ; EAX = EAX + EBX = 60
    
    ; 现在EAX寄存器中保存了总和：60
    
    ; 程序退出（Linux系统调用）
    mov ebx, 0          ; 返回码0
    mov eax, 1          ; sys_exit系统调用号
    int 0x80            ; 调用内核
