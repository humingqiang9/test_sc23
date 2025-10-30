#!/bin/bash

get_system_info() {
    # Obtém informações do sistema
    local hostname=$(hostname)
    local username=$(whoami)
    local os_info=$(cat /etc/os-release | grep "PRETTY_NAME" | cut -d'=' -f2 | tr -d '"')
    local kernel_version=$(uname -r)
    local uptime_info=$(uptime)
    local memory_info=$(free -h)
    local disk_info=$(df -h / | tail -n +2)
    local cpu_info=$(lscpu | head -n 5 | grep "Model name" | cut -d':' -f2 | xargs)
    local ip_address=$(hostname -I | xargs)

    # Gera um nome de arquivo aleatório
    local random_filename="SystemInfo_$(date +%Y%m%d_%H%M%S)_$(printf "%04d" $((RANDOM % 10000))).txt"

    # Cria o conteúdo do arquivo
    echo "=== Informações do Sistema ===" > "$random_filename"
    echo "Nome do Computador: $hostname" >> "$random_filename"
    echo "Nome de Usuário: $username" >> "$random_filename"
    echo "Sistema Operacional: $os_info" >> "$random_filename"
    echo "Versão do Kernel: $kernel_version" >> "$random_filename"
    echo "Tempo de Atividade: $uptime_info" >> "$random_filename"
    echo "" >> "$random_filename"
    echo "Memória:" >> "$random_filename"
    echo "$memory_info" >> "$random_filename"
    echo "" >> "$random_filename"
    echo "Espaço em Disco:" >> "$random_filename"
    echo "$disk_info" >> "$random_filename"
    echo "" >> "$random_filename"
    echo "Processador: $cpu_info" >> "$random_filename"
    echo "Endereço IP: $ip_address" >> "$random_filename"

    echo "Informações do sistema salvas em: $random_filename"
    
    # Retorna o caminho do arquivo criado
    echo "$random_filename"
}

# Torna o script executável
chmod +x "$0"

# Chama a função
get_system_info