# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - this would need to be configured based on your cloud provider
    # For example, aws, azurerm, google, etc.
  }
}

# Example virtual machine resource (using azurerm as an example)
# Note: This is a template that would need actual provider configuration and authentication
resource "azurerm_resource_group" "vm_resource_group" {
  name     = "vm-resource-group"
  location = "West Europe"
}

resource "azurerm_virtual_network" "vm_network" {
  name                = "vm-virtual-network"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.vm_resource_group.location
  resource_group_name = azurerm_resource_group.vm_resource_group.name
}

resource "azurerm_subnet" "vm_subnet" {
  name                 = "vm-subnet"
  resource_group_name  = azurerm_resource_group.vm_resource_group.name
  virtual_network_name = azurerm_virtual_network.vm_network.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_network_interface" "vm_nic" {
  name                = "vm-network-interface"
  location            = azurerm_resource_group.vm_resource_group.location
  resource_group_name = azurerm_resource_group.vm_resource_group.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.vm_subnet.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_virtual_machine" "vm" {
  name                  = "vm-server"
  location              = azurerm_resource_group.vm_resource_group.location
  resource_group_name   = azurerm_resource_group.vm_resource_group.name
  network_interface_ids = [azurerm_network_interface.vm_nic.id]
  vm_size               = "Standard_B1s"

  storage_os_disk {
    name          = "vm-os-disk"
    caching       = "ReadWrite"
    create_option = "FromImage"
    managed_disk_type = "Standard_LRS"
  }

  storage_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }

  os_profile {
    computer_name  = "vmserver"
    admin_username = "terraform"
    admin_password = "Password123!"
  }

  os_profile_linux_config {
    disable_password_authentication = false
  }
}