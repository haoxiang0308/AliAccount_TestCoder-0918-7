; x86汇编程序：计算寄存器的和
section .data
    msg db 'Register sum calculation completed', 0xA, 0

section .bss
    sum_result resb 4    ; 用于存储结果的内存空间

section .text
    global _start

_start:
    ; 使用不同的寄存器来计算和
    mov eax, 5          ; 将5放入EAX寄存器
    mov ebx, 15         ; 将15放入EBX寄存器
    mov ecx, 25         ; 将25放入ECX寄存器
    mov edx, 35         ; 将35放入EDX寄存器
    
    ; 将这些寄存器的值相加
    push eax            ; 保存EAX的初始值
    add eax, ebx        ; EAX = EAX + EBX = 5 + 15 = 20
    add eax, ecx        ; EAX = EAX + ECX = 20 + 25 = 45
    add eax, edx        ; EAX = EAX + EDX = 45 + 35 = 80
    
    ; 将最终结果存储到内存中
    mov [sum_result], eax
    
    ; 输出完成消息
    pop eax             ; 恢复原始EAX值
    mov edx, 30         ; 消息长度
    mov ecx, msg        ; 消息内容
    mov ebx, 1          ; 文件描述符 (stdout)
    mov eax, 4          ; sys_write
    int 0x80
    
    ; 程序正常退出
    mov eax, 1          ; sys_exit
    mov ebx, 0          ; 退出状态
    int 0x80