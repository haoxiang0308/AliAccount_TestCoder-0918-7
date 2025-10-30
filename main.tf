# Define a random string for the filename
resource "random_string" "filename" {
  length  = 8
  special = false
  upper   = false
}

# Define the output for public IP
output "public_ip" {
  value = var.public_ip
  description = "Public IP address"
}

# Use external data source to write the IP to a file with random name
data "external" "save_ip_to_file" {
  program = ["bash", "-c", "echo '{\"public_ip\":\"${var.public_ip}\"}' > ./ip_${random_string.filename.result}.json && echo '{}'"]
  depends_on = [random_string.filename]
}

variable "public_ip" {
  description = "The public IP to save"
  type        = string
  default     = "127.0.0.1"  # Default for example purposes
}