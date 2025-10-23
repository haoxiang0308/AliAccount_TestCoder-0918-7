terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

variable "instance_type" {
  description = "Instance type for the virtual machine"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the virtual machine (AWS-specific)"
  type        = string
  default     = "ami-0c55b159cbfafe1d0"
}

variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "example-vm"
}

resource "aws_instance" "vm" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = var.vm_name
  }
}

output "instance_id" {
  description = "ID of the created instance"
  value       = aws_instance.vm.id
}

output "public_ip" {
  description = "Public IP address of the instance"
  value       = aws_instance.vm.public_ip
}
