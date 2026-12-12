data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "module_sg" {
  # Using the variable ensures each environment gets a unique name!
  name        = "${var.environment}-security-group"
  description = "Security Group for ${var.environment} environment"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP"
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

resource "aws_instance" "dynamic_instance" {

  ami             = var.aws_ami_id
  instance_type   = var.instance_type
  security_groups = [aws_security_group.module_sg.name]
  key_name        = var.aws_key_name

  root_block_device {
    volume_size = var.aws_default_root_storage_size
    volume_type = "gp3"

  }

  tags = {
    Name        = "${var.environment}-instance"
    environment = var.environment
  }
}

resource "aws_s3_bucket" "s3_bucket" {

  bucket = "s3-${var.environment}-terraform-aws-practice"

  tags = {
    Name        = "${var.environment}-s3-bucket-for-terraform-practice"
    environment = var.environment
  }
}
