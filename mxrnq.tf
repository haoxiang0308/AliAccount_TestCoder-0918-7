resource "aws_instance" "example" {
  count         = length(var.instances)
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "${var.prefix}-${count.index + 1}"
  }
}

variable "instances" {
  description = "List of instance configurations"
  type        = list(object({
    name        = string
    instance_id = string
  }))
  default = [
    {
      name        = "web-server-1"
      instance_id = "i-0123456789abcdef0"
    },
    {
      name        = "web-server-2"
      instance_id = "i-0987654321fedcba0"
    },
    {
      name        = "database-1"
      instance_id = "i-0a1b2c3d4e5f6g7h8"
    }
  ]
}

variable "ami_id" {
  description = "AMI ID for the instances"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
}

variable "instance_type" {
  description = "Instance type"
  type        = string
  default     = "t2.micro"
}

variable "prefix" {
  description = "Prefix for instance names"
  type        = string
  default     = "prod"
}