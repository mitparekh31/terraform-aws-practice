data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical's Official AWS Account ID

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_default_vpc" default {
  
} 

# creating security group for the EC2 instance

resource "aws_security_group" "my_sg" {

  name = "terraform-web-sg"
  vpc_id = aws_default_vpc.default.id

  ingress {
    description = "Allow SSH inbound traffic"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP inbound traffic"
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
  tags = {
    Name        = "terraform-web-sg"
    Environment = var.environment
  }
}


# create a Ec2 instance

resource "aws_instance" "web" {
  ami             = data.aws_ami.ubuntu.id
  instance_type   = var.instance_type
  vpc_security_group_ids = [aws_security_group.my_sg.id]

  user_data       = <<-EOF
        #!/bin/bash
        apt-get update -y       
        apt-get install nginx -y 
        systemctl enable nginx
        systemctl start nginx
        echo "Hello from Terraform EC2" > /var/www/html/index.html
    EOF

  tags = {
    Name        = "terraform-web-server"
    Environment = var.environment
  }
}