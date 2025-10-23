# Terraform configuration for a virtual machine

# Define required providers
terraform {
  required_providers {
    # Example using AWS provider - adjust as needed for your cloud provider
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define variables
variable "instance_type" {
  description = "Instance type for the virtual machine"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the virtual machine (AWS-specific)"
  type        = string
  default     = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI
}

variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "example-vm"
}

# Create a virtual machine instance
resource "aws_instance" "vm" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = var.vm_name
  }

  # Optional: Add key pair for SSH access
  # key_name = "your-key-pair"

  # Optional: Add security group
  # vpc_security_group_ids = [aws_security_group.vm_sg.id]
}

# Optional: Create a security group for the VM
resource "aws_security_group" "vm_sg" {
  name_prefix = "${var.vm_name}-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Output the instance ID and public IP
output "instance_id" {
  description = "ID of the created instance"
  value       = aws_instance.vm.id
}

output "public_ip" {
  description = "Public IP address of the instance"
  value       = aws_instance.vm.public_ip
}