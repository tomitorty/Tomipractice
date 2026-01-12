provider "aws" {
  region = "eu-west-2"
}

resource "aws_instance" "my_ec2" {
  ami           = "ami-046c2381f11878233"  # Ubuntu 22.04 LTS in eu-west-2
  instance_type = "t2.micro"
  key_name      = "OLApemKey"                 # Replace with your actual key pair name

  tags = {
    Name = "MyFirstTerraformInstance"
  }

  # Optional: Security group to allow SSH
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
}

resource "aws_security_group" "allow_ssh" {
  name        = "allow_ssh"
  description = "Allow SSH inbound traffic"

  ingress {
    description = "SSH from anywhere"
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