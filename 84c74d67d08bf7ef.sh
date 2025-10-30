#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local number=$1
    
    # Verifica se o número é divisível por 2
    if [ $((number % 2)) -eq 0 ]; then
        return 0  # Retorna sucesso (0) se for par
    else
        return 1  # Retorna falha (1) se for ímpar
    fi
}

# Exemplo de uso da função
if [ $# -eq 1 ]; then
    if is_even $1; then
        echo "$1 é um número par."
    else
        echo "$1 é um número ímpar."
    fi
else
    echo "Uso: $0 <número>"
    echo "Exemplo: $0 4"
fi