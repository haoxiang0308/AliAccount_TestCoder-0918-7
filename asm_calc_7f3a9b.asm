; x86 Assembly program to calculate sum of registers and store result
section .data
    output_val dd 0      ; Memory location to store the calculated sum

section .bss
    ; Uninitialized data section if needed

section .text
    global _start

_start:
    ; Load initial values into registers
    mov eax, 100         ; Initialize EAX with 100
    mov ebx, 200         ; Initialize EBX with 200
    mov ecx, 300         ; Initialize ECX with 300
    mov edx, 400         ; Initialize EDX with 400

    ; Perform addition operations
    lea esi, [eax + ebx] ; ESI = EAX + EBX using LEA instruction
    add esi, ecx         ; ESI = ESI + ECX = EAX + EBX + ECX
    add esi, edx         ; ESI = ESI + EDX = EAX + EBX + ECX + EDX

    ; Save the result to memory
    mov [output_val], esi ; Store the sum (1000) to output_val

    ; Properly terminate the program
    mov eax, 1           ; System call for exit
    mov ebx, 0           ; Exit status code
    int 0x80             ; Invoke kernel