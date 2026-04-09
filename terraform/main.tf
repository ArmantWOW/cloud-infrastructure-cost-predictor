terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# 1. Firewall: Open port 8000 for FastAPI and 22 for SSH
resource "aws_security_group" "ml_app_sg" {
  name        = "ml_predictor_sg_v2"
  description = "Allow traffic for ML API"

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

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

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 2. Server: Provision Ubuntu and install Docker automatically
resource "aws_instance" "ml_api_server" {
  ami           = "ami-0c7217cdde317cfec" # Ubuntu 22.04 LTS
  instance_type = var.instance_type             # Free Tier
  key_name = var.key_name
  vpc_security_group_ids = [aws_security_group.ml_app_sg.id]

  # The Bootstrap Script
  user_data = <<-EOF
              #!/bin/bash
              sudo apt-get update -y
              sudo apt-get install -y docker.io
              sudo systemctl start docker
              sudo systemctl enable docker
              # Pull and run your specific version 2.0 image
              sudo docker run -d -p 8000:8000 ${var.docker_image}
              EOF

  tags = {
    Name = "ML-Inference-Server"
  }
}

# 3. Output: Show the Public IP so you can test it
output "instance_public_ip" {
  value = aws_instance.ml_api_server.public_ip
}