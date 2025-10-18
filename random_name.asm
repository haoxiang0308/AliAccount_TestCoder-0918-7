section .data
    result db 0

section .text
    global _start

_start:
    ; 使用寄存器进行计算
    mov eax, 10      ; 将10放入eax寄存器
    mov ebx, 20      ; 将20放入ebx寄存器
    add eax, ebx     ; eax = eax + ebx，即eax = 10 + 20 = 30
    mov [result], al ; 将结果的低8位保存到内存位置result

    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核