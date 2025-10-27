; x86汇编程序：计算寄存器的和 - 随机命名文件
section .data
    msg db 'Register sum calculation: ', 0

section .bss
    output_buffer resb 10

section .text
    global _start

_start:
    ; 初始化寄存器
    mov eax, 12       ; EAX = 12
    mov ebx, 23       ; EBX = 23
    mov ecx, 34       ; ECX = 34
    mov edx, 45       ; EDX = 45

    ; 计算寄存器的和
    add eax, ebx      ; EAX = EAX + EBX = 12 + 23 = 35
    add eax, ecx      ; EAX = EAX + ECX = 35 + 34 = 69
    add eax, edx      ; EAX = EAX + EDX = 69 + 45 = 114

    ; 将结果存储到内存
    mov [output_buffer], eax

    ; 程序退出
    mov eax, 1        ; sys_exit
    mov ebx, 0        ; exit status
    int 0x80