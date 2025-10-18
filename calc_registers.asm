; x86 Assembly program to calculate sum of registers and store result
section .data
    sum_result dd 0      ; Variable to store the sum result (32-bit)

section .text
    global _start

_start:
    ; Initialize registers with different values
    mov eax, 5           ; Load value 5 into EAX
    mov ebx, 15          ; Load value 15 into EBX
    mov ecx, 25          ; Load value 25 into ECX
    mov edx, 35          ; Load value 35 into EDX

    ; Calculate sum using EAX as accumulator
    add eax, ebx         ; EAX = EAX + EBX = 5 + 15 = 20
    add eax, ecx         ; EAX = EAX + ECX = 20 + 25 = 45
    add eax, edx         ; EAX = EAX + EDX = 45 + 35 = 80

    ; Store the final sum in the memory location
    mov [sum_result], eax ; Store the calculated sum in 'sum_result'

    ; Exit the program properly
    mov eax, 1           ; sys_exit system call number
    mov ebx, 0           ; exit status
    int 0x80             ; invoke system call