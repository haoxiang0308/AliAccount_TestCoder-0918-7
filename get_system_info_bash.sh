#!/bin/bash

# Função para obter informações do sistema e salvar em um arquivo com nome aleatório
get_system_info_to_file() {
    # Obtém informações do sistema
    local computer_name=$(hostname)
    local user_name=$(whoami)
    local os_info=$(uname -s)
    local os_version=$(uname -r)
    local total_memory=$(free -h | awk '/^Mem:/ {print $2}')
    local free_memory=$(free -h | awk '/^Mem:/ {print $4}')
    local processor_info=$(lscpu | awk '/Model name:/ {sub(/^Model name:[[:space:]]*/, ""); print; exit}')
    local uptime_info=$(uptime -p)
    local current_time=$(date)
    
    # Cria string formatada com as informações
    local info_string="Informações do Sistema\n"
    info_string+="=====================\n"
    info_string+="ComputerName : $computer_name\n"
    info_string+="UserName : $user_name\n"
    info_string+="OS : $os_info\n"
    info_string+="OSVersion : $os_version\n"
    info_string+="TotalPhysicalMemory : $total_memory\n"
    info_string+="FreePhysicalMemory : $free_memory\n"
    info_string+="Processor : $processor_info\n"
    info_string+="Uptime : $uptime_info\n"
    info_string+="CurrentTime : $current_time\n"
    
    # Gera um nome de arquivo aleatório
    local random_filename="system_info_$(($RANDOM % 999999)).txt"
    
    # Salva as informações no arquivo
    echo -e "$info_string" > "$random_filename"
    
    echo "Informações do sistema salvas em: $random_filename"
    echo "$random_filename"
}

# Chama a função
get_system_info_to_file