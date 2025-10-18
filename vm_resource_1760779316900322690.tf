resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}

# Optional: Define variables for flexibility
variable "instance_type" {
  description = "The type of instance to provision"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "The AMI ID to use for the instance"
  type        = string
  default     = "ami-0c55b159cbfafe1d0"
}

# Updated resource using variables
resource "aws_instance" "vm_with_variables" {
  ami           = var.ami_id
  instance_type = var.instance_type
  
  tags = {
    Name = "vm-with-variables"
  }
}
