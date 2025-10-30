# Define a Terraform output for the public IP
output "public_ip" {
  value       = var.public_ip
  description = "Public IP address"
  sensitive   = false
}

# Define variable for the public IP
variable "public_ip" {
  description = "Public IP address"
  type        = string
  default     = "1.2.3.4"  # Default value for demonstration
}