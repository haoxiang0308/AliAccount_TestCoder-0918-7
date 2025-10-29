section .data
    num1 dd 10          ; 第一个数字
    num2 dd 20          ; 第二个数字
    result dd 0         ; 存储结果

section .text
    global _start

_start:
    ; 将num1加载到eax寄存器
    mov eax, [num1]
    
    ; 将num2加载到ebx寄存器
    mov ebx, [num2]
    
    ; 计算和 (eax = eax + ebx)
    add eax, ebx
    
    ; 将结果存储到result变量
    mov [result], eax

    ; 退出程序
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码
    int 0x80            ; 调用内核