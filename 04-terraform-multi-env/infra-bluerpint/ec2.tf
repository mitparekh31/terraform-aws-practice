# 1. Generate a secure, cryptographic 4096-bit RSA Private Key
resource "tls_private_key" "custom_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Register the Public Key portion with AWS so EC2 can accept it
resource "aws_key_pair" "custom_vpc_key" {
  key_name   = "${var.environment}-custom-vpc-key"
  public_key = tls_private_key.custom_key.public_key_openssh

  tags = {
    Name      = "${var.environment}-key"
    ManagedBy = "Terraform"
  }
}

# Save the Private Key portion into your local directory folder as a .pem file
resource "local_sensitive_file" "private_key_download" {
  filename        = "${path.root}/${var.environment}-custom-vpc-key.pem"
  content         = tls_private_key.custom_key.private_key_pem
  file_permission = "0600" 
}

data "aws_ami" "ubuntu_ami_id" {
  most_recent = true
  owners      = ["099720109477"] 

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }
}

resource "aws_security_group" "aws_sg" {
  name        = "${var.environment}-environment-sg"
  description = "Security group for ${var.environment} environment"
  vpc_id      = aws_vpc.myvpc.id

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

resource "aws_instance" "myec2s" {
  count         = var.instance_count
  ami           = data.aws_ami.ubuntu_ami_id.id
  instance_type = var.instance_type
  vpc_zone_identifier = [
        aws_subnet.public_subnet_1.id,
        aws_subnet.public_subnet_2.id
    ]
  vpc_security_group_ids = [aws_security_group.aws_sg.id]
  key_name = aws_key_pair.custom_vpc_key.key_name

  root_block_device {
    volume_type = "gp3"
    volume_size = var.volume_size
  }

  tags = {
     Name = "${var.environment}-WebServer-${count.index + 1}" 
    }  
}
