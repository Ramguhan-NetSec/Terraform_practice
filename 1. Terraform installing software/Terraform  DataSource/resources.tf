
data "aws_availability_zones" "available" {}


resource "aws_security_group" "allow_ssh_http" {
  name        = "allow_ssh_http"
  description = "Allow SSH and HTTP inbound traffic"

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP for Nginx"
    from_port   = 80
    to_port     = 80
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

resource "aws_instance" "MyFirstInstance" {
  count                  = 1
  ami                    = lookup(var.AMIS, var.AWS_REGION)
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_ssh_http.id]
  availability_zone = data.aws_availability_zones.available.names[2]

  tags = {
    Name = "demoinstance-${count.index}"
  }
}