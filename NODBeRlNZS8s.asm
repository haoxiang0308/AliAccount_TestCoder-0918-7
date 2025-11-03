section .text
    global _start

; Function to add two numbers
; Takes two integer arguments and returns their sum
add_numbers:
    ; Function prologue
    push    ebp
    mov     ebp, esp
    
    ; Load the two arguments from stack
    mov     eax, [ebp + 8]   ; First argument
    mov     ebx, [ebp + 12]  ; Second argument
    
    ; Add the two numbers
    add     eax, ebx         ; Result stored in eax
    
    ; Function epilogue
    mov     esp, ebp
    pop     ebp
    ret

_start:
    ; Example usage of the function
    push    5                ; Second argument
    push    3                ; First argument
    call    add_numbers      ; Call the function
    add     esp, 8           ; Clean up stack (2 arguments * 4 bytes each)
    
    ; Exit the program
    mov     ebx, 0           ; Exit status
    mov     eax, 1           ; System call number for exit
    int     0x80             ; Call kernel