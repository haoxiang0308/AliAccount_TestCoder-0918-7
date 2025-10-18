; x86 Assembly program to calculate sum of registers and store result
section .data
    result db 0          ; Variable to store the sum result

section .text
    global _start

_start:
    ; Initialize some registers with values
    mov eax, 10          ; Load value 10 into EAX
    mov ebx, 20          ; Load value 20 into EBX
    mov ecx, 30          ; Load value 30 into ECX
    mov edx, 40          ; Load value 40 into EDX

    ; Calculate sum of all registers
    mov esi, eax         ; Copy EAX to ESI for calculation
    add esi, ebx         ; Add EBX to ESI (ESI = EAX + EBX)
    add esi, ecx         ; Add ECX to ESI (ESI = EAX + EBX + ECX)
    add esi, edx         ; Add EDX to ESI (ESI = EAX + EBX + ECX + EDX)

    ; Store the result in the memory location
    mov [result], esi    ; Store the calculated sum in 'result'

    ; Exit the program
    mov eax, 1           ; sys_exit system call number
    mov ebx, 0           ; exit status
    int 0x80             ; invoke system call