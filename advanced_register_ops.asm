; x86汇编程序：高级寄存器操作和计算
; 使用nasm汇编器编译

section .data
    array   dd  5, 10, 15, 20, 25    ; 数组包含5个数字
    array_size  equ 5                 ; 数组大小
    total   dd  0                     ; 存储总和

section .text
    global _start

_start:
    mov ecx, array_size      ; 循环计数器，使用ecx寄存器
    mov esi, 0               ; 数组索引，使用esi寄存器
    mov eax, 0               ; 累加器，使用eax寄存器
    
sum_loop:
    add eax, [array + esi*4] ; 将数组元素加到eax寄存器
    inc esi                  ; 增加索引
    loop sum_loop            ; 循环直到ecx为0
    
    mov [total], eax         ; 将最终结果保存到total变量
    
    ; 程序退出
    mov eax, 1               ; sys_exit系统调用号
    mov ebx, 0               ; 退出状态
    int 0x80                 ; 调用系统中断