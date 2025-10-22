; x86汇编程序：使用寄存器计算多个数的和
section .data
    num1 dd 10          ; 第一个数字
    num2 dd 20          ; 第二个数字
    num3 dd 30          ; 第三个数字
    num4 dd 40          ; 第四个数字
    result dd 0         ; 存储结果

section .text
    global _start

_start:
    ; 将第一个数字加载到eax寄存器
    mov eax, [num1]
    
    ; 将第二个数字加到eax
    mov ebx, [num2]
    add eax, ebx
    
    ; 将第三个数字加到eax
    mov ecx, [num3]
    add eax, ecx
    
    ; 将第四个数字加到eax
    mov edx, [num4]
    add eax, edx
    
    ; 将最终结果存储到result变量
    mov [result], eax
    
    ; 退出程序
    mov ebx, 0          ; 退出状态
    mov eax, 1          ; sys_exit系统调用号
    int 0x80            ; 调用内核