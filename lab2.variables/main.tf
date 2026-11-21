resource "aws_instance" "mongodb" {
  ami               = "ami-0055977a6e828a4f4"
  instance_type     = var.instance_type
  
  tags = {
    Name = "mongodb"
    Environment = var.environment
  }

}

