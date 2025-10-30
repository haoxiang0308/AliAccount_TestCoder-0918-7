; Programa em assembly x86-64 para demonstrar acesso à memória e salvamento em arquivo com nome aleatório
; Compilado com NASM: nasm -f elf64 memory_access.asm -o memory_access.o && ld memory_access.o -o memory_access

section .data
    ; Dados que serão armazenados na memória
    buffer db 'Dados armazenados na memoria!', 10  ; String com caractere de nova linha
    buffer_len equ $ - buffer                      ; Comprimento da string
    
    ; Modelo para o nome do arquivo com caracteres que podem ser modificados para criar "nome aleatório"
    filename_template db 'random_file_', 0
    random_chars db '0123456789ABCDEF', 0         ; Caracteres possíveis para o nome aleatório
    filename db 'random_file______.txt', 0        ; Buffer para nome do arquivo (16 caracteres + .txt + 0)
    
    ; Mensagem para sys_write
    msg_success db 'Dados salvos no arquivo: ', 0
    msg_success_len equ $ - msg_success - 1
    newline db 10       ; caractere de nova linha

section .bss

section .text
    global _start

_start:
    ; Gerar caracteres aleatórios para o nome do arquivo
    ; Neste exemplo, usarei valores fixos como "aleatórios" para simplicidade
    ; Em um sistema real, usaria uma chamada de sistema para obter valores aleatórios
    mov byte [filename + 11], 'A'  ; Primeiro caractere aleatório
    mov byte [filename + 12], '3'  ; Segundo caractere aleatório
    mov byte [filename + 13], 'F'  ; Terceiro caractere aleatório
    mov byte [filename + 14], '7'  ; Quarto caractere aleatório
    mov byte [filename + 15], '2'  ; Quinto caractere aleatório
    
    ; Abrir/criar arquivo para escrita
    mov rax, 2          ; sys_open
    mov rdi, filename   ; nome do arquivo
    mov rsi, 577        ; flags: O_CREAT | O_WRONLY | O_TRUNC (64|512|1)
    mov rdx, 0644q      ; permissões do arquivo
    syscall
    
    ; Verificar se a abertura do arquivo foi bem-sucedida
    cmp rax, 0
    jl error_exit
    
    mov rdi, rax        ; fd do arquivo
    
    ; Escrever dados no arquivo
    mov rax, 1          ; sys_write
    mov rsi, buffer     ; buffer de dados
    mov rdx, buffer_len ; tamanho dos dados
    syscall
    
    ; Fechar o arquivo
    mov rax, 3          ; sys_close
    ; rdi já contém o fd
    syscall
    
    ; Imprimir mensagem de sucesso
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, msg_success
    mov rdx, msg_success_len
    syscall
    
    ; Imprimir nome do arquivo
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, filename
    mov rdx, 20         ; comprimento do nome do arquivo
    syscall
    
    ; Imprimir nova linha
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, newline
    mov rdx, 1          ; comprimento da nova linha
    syscall

    ; Encerrar programa
    mov rax, 60         ; sys_exit
    mov rdi, 0          ; código de saída
    syscall

error_exit:
    ; Em caso de erro, sair com código 1
    mov rax, 60         ; sys_exit
    mov rdi, 1          ; código de saída de erro
    syscall