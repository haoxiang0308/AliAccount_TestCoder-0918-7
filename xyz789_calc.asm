; x86汇编程序：使用寄存器计算和
section .data
    val1 dd 50          ; 第一个值
    val2 dd 75          ; 第二个值
    val3 dd 25          ; 第三个值
    total dd 0          ; 存储总和

section .text
    global _start

_start:
    ; 使用多个寄存器进行计算
    mov eax, [val1]     ; 将第一个值加载到eax
    mov ebx, [val2]     ; 将第二个值加载到ebx
    mov ecx, [val3]     ; 将第三个值加载到ecx
    
    ; 计算总和
    add eax, ebx        ; eax = eax + ebx
    add eax, ecx        ; eax = eax + ecx
    
    ; 将结果存储到内存
    mov [total], eax    ; 将结果保存到total变量
    
    ; 程序正常退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核
