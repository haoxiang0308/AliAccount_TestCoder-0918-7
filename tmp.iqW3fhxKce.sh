#!/bin/bash

# Função para verificar se um número é par
eh_par() {
    local numero=$1
    
    # Verifica se o número é par usando o operador de módulo
    if [ $((numero % 2)) -eq 0 ]; then
        echo "O número $numero é par"
        return 0
    else
        echo "O número $numero é ímpar"
        return 1
    fi
}

# Exemplo de uso da função
if [ $# -eq 1 ]; then
    eh_par $1
else
    echo "Uso: $0 <número>"
    echo "Exemplo: $0 4"
fi