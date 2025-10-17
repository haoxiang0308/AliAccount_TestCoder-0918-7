import subprocess
import os


class Puppet:
    """
    Класс для настройки сети с помощью Puppet
    """
    
    def __init__(self, config_file=None):
        """
        Инициализация класса Puppet
        
        :param config_file: Путь к файлу конфигурации Puppet (опционально)
        """
        self.config_file = config_file
    
    def setup_network_interface(self, interface_name, ip_address, netmask=None, gateway=None):
        """
        Настройка сетевого интерфейса
        
        :param interface_name: Имя сетевого интерфейса (например, eth0)
        :param ip_address: IP-адрес для интерфейса
        :param netmask: Маска подсети (опционально)
        :param gateway: Шлюз по умолчанию (опционально)
        """
        try:
            # Установка IP-адреса
            cmd = f"ip addr add {ip_address} dev {interface_name}"
            if netmask:
                cmd += f"/{netmask}"
            subprocess.run(cmd.split(), check=True)
            
            # Включение интерфейса
            subprocess.run(["ip", "link", "set", interface_name, "up"], check=True)
            
            # Установка шлюза, если указан
            if gateway:
                subprocess.run(["ip", "route", "add", "default", "via", gateway, "dev", interface_name], check=True)
                
            print(f"Сетевой интерфейс {interface_name} успешно настроен")
        except subprocess.CalledProcessError as e:
            print(f"Ошибка при настройке интерфейса {interface_name}: {e}")
    
    def setup_dns(self, dns_servers):
        """
        Настройка DNS-серверов
        
        :param dns_servers: Список DNS-серверов
        """
        try:
            with open("/etc/resolv.conf", "w") as f:
                for server in dns_servers:
                    f.write(f"nameserver {server}\n")
            print("DNS-серверы успешно настроены")
        except Exception as e:
            print(f"Ошибка при настройке DNS: {e}")
    
    def apply_config(self):
        """
        Применение конфигурации Puppet (если указан файл конфигурации)
        """
        if self.config_file and os.path.exists(self.config_file):
            try:
                subprocess.run(["puppet", "apply", self.config_file], check=True)
                print("Конфигурация Puppet успешно применена")
            except subprocess.CalledProcessError as e:
                print(f"Ошибка при применении конфигурации Puppet: {e}")
        else:
            print("Файл конфигурации Puppet не указан или не существует")
    
    def setup_hostname(self, hostname):
        """
        Настройка имени хоста
        
        :param hostname: Имя хоста для установки
        """
        try:
            with open("/etc/hostname", "w") as f:
                f.write(hostname + "\n")
            subprocess.run(["hostname", hostname], check=True)
            print(f"Имя хоста установлено в {hostname}")
        except Exception as e:
            print(f"Ошибка при настройке имени хоста: {e}")