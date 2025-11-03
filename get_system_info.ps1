# Função PowerShell para obter informações do sistema e salvar em um arquivo com nome aleatório
function Get-SystemInfoToFile {
    # Obtém informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-WmiObject -Class Win32_OperatingSystem).Caption
        OSVersion = (Get-WmiObject -Class Win32_OperatingSystem).Version
        TotalPhysicalMemory = (Get-WmiObject -Class Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-WmiObject -Class Win32_OperatingSystem).FreePhysicalMemory
        Processor = (Get-WmiObject -Class Win32_Processor).Name
        TotalVisibleMemorySize = (Get-WmiObject -Class Win32_OperatingSystem).TotalVisibleMemorySize
        FreeSpace = (Get-WmiObject -Class Win32_OperatingSystem).FreeSpace
        LastBootUpTime = (Get-WmiObject -Class Win32_OperatingSystem).LastBootUpTime
    }

    # Converte para string formatada
    $infoString = "Informações do Sistema`n"
    $infoString += "=" * 30 + "`n"
    foreach ($key in $systemInfo.Keys) {
        if ($key -eq "TotalPhysicalMemory" -or $key -eq "FreePhysicalMemory" -or $key -eq "TotalVisibleMemorySize") {
            # Converte bytes para GB para melhor leitura
            $value = [math]::Round($systemInfo[$key] / 1GB, 2)
            $infoString += "$key : $value GB`n"
        } else {
            $infoString += "$key : $($systemInfo[$key])`n"
        }
    }

    # Gera um nome de arquivo aleatório
    $randomFileName = "system_info_" + (Get-Random -Maximum 999999) + ".txt"
    
    # Salva as informações no arquivo
    $infoString | Out-File -FilePath $randomFileName -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $randomFileName"
    return $randomFileName
}

# Chama a função
Get-SystemInfoToFile