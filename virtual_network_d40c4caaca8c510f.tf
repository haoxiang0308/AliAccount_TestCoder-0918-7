# Terraform module to create a virtual network

# Define the required providers
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

# Define input variables
variable "resource_group_name" {
  description = "The name of the resource group to deploy the virtual network in"
  type        = string
}

variable "location" {
  description = "The location/region for the virtual network"
  type        = string
  default     = "East US"
}

variable "virtual_network_name" {
  description = "The name of the virtual network"
  type        = string
  default     = "my-virtual-network"
}

variable "address_space" {
  description = "The address space for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_name" {
  description = "The name of the subnet"
  type        = string
  default     = "default-subnet"
}

variable "subnet_address_prefix" {
  description = "The address prefix for the subnet"
  type        = string
  default     = "10.0.1.0/24"
}

# Create a virtual network
resource "azurerm_virtual_network" "vnet" {
  name                = var.virtual_network_name
  address_space       = var.address_space
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = {
    Environment = "Demo"
    Project     = "VirtualNetwork"
  }
}

# Create a subnet within the virtual network
resource "azurerm_subnet" "subnet" {
  name                 = var.subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.subnet_address_prefix]
}

# Output the virtual network ID
output "virtual_network_id" {
  description = "The ID of the virtual network"
  value       = azurerm_virtual_network.vnet.id
}

# Output the subnet ID
output "subnet_id" {
  description = "The ID of the subnet"
  value       = azurerm_subnet.subnet.id
}