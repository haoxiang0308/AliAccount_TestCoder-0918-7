section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    result resb 10

section .text
    global _start

_start:
    ; Initialize registers with values to add
    mov eax, 10      ; First number
    mov ebx, 20      ; Second number
    mov ecx, 30      ; Third number
    mov edx, 40      ; Fourth number

    ; Calculate sum using registers
    add eax, ebx     ; eax = eax + ebx (10 + 20 = 30)
    add eax, ecx     ; eax = eax + ecx (30 + 30 = 60)
    add eax, edx     ; eax = eax + edx (60 + 40 = 100)

    ; Store the result in memory (for demonstration)
    mov [result], eax

    ; Exit program
    mov eax, 1       ; sys_exit
    mov ebx, 0       ; exit status
    int 0x80