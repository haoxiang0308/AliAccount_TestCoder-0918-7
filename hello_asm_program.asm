section .data
    hello_msg db 'Hello', 0xA    ; String with newline character
    msg_len equ $ - hello_msg    ; Length of the string

section .text
    global _start

_start:
    ; Write system call
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, hello_msg  ; message to write
    mov rdx, msg_len    ; message length
    syscall

    ; Exit system call
    mov rax, 60         ; sys_exit
    mov rdi, 0          ; exit status
    syscall