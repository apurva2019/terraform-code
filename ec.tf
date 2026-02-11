
resource "aws_default_vpc" "default" {
}

# Create SSH key
resource "aws_key_pair" "my_key" {
  key_name   = "terraform-key-new"
  public_key = file("terraform-key-new.pub")
}

# Create security group
resource "aws_security_group" "allow_ssh_http" {
  name        = "terraform-sg-new"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_default_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "terraform-sg-new"
  }
}

# Create EC2 instance
resource "aws_instance" "web" {
  ami                    = "ami-0532be01f26a3de55"
  instance_type          = "t2.micro"
  key_name               = aws_key_pair.my_key.key_name
  vpc_security_group_ids = [aws_security_group.allow_ssh_http.id]

  root_block_device {
    volume_size = 15
    volume_type = "gp3"
  }

  tags = {
    Name = "Terraform_Instance"
  }
}

