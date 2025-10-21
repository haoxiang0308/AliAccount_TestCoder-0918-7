resource "aws_instance" "my_vm" {
  ami           = "ami-0c02fb55956c7d316"  # Ubuntu Server 20.04 LTS (HVM)
  instance_type = "t3.micro"
  
  tags = {
    Name = "my-vm-instance"
  }
}