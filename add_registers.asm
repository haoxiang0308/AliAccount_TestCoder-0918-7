; x86汇编程序 - 使用寄存器计算和
section .data
    result db 0          ; 存储结果

section .text
    global _start

_start:
    ; 将两个数值加载到寄存器中
    mov eax, 15          ; 将15加载到EAX寄存器
    mov ebx, 25          ; 将25加载到EBX寄存器
    
    ; 计算和（EAX + EBX）
    add eax, ebx         ; EAX = EAX + EBX
    
    ; 将结果存储到内存中
    mov [result], eax    ; 将EAX的值存储到result位置
    
    ; 程序退出
    mov eax, 1           ; 系统调用号 (sys_exit)
    mov ebx, 0           ; 退出状态
    int 0x80             ; 调用内核