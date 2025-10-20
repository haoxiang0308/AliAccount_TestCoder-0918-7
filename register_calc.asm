; x86汇编程序：使用多个寄存器计算和
; 使用nasm汇编器编译

section .data
    val1    dd  15          ; 第一个值
    val2    dd  25          ; 第二个值
    val3    dd  30          ; 第三个值
    sum     dd  0           ; 存储总和

section .text
    global _start

_start:
    ; 使用不同的寄存器来计算三个数的和
    mov eax, [val1]       ; 将val1加载到eax
    mov ebx, [val2]       ; 将val2加载到ebx
    mov ecx, [val3]       ; 将val3加载到ecx
    
    add eax, ebx          ; eax = eax + ebx
    add eax, ecx          ; eax = eax + ecx (现在eax包含三个数的和)
    
    mov [sum], eax        ; 将最终结果保存到sum变量
    
    ; 程序退出
    mov eax, 1            ; sys_exit系统调用号
    mov ebx, 0            ; 退出状态
    int 0x80              ; 调用系统中断