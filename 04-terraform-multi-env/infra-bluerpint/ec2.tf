
# ===================================
# 1. UBUNTU AMI DATA SOURCE
# ===================================

data "aws_ami" "ubuntu_ami_id" {
  most_recent = true

  owners = ["099720109477"]

  filter {
    name = "name"

    values = [
      "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
    ]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}


# ===================================
# 2. APPLICATION SECURITY GROUP
# ===================================

resource "aws_security_group" "aws_sg" {
  name        = "${var.environment}-application-sg"
  description = "Security group for application EC2 instances"

  vpc_id = aws_vpc.myvpc.id

  ingress {
    description     = "Allow HTTP only from ALB"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.environment}-application-sg"
  }
}


# ===================================
# 3. EC2 INSTANCES
# ===================================

resource "aws_instance" "myec2s" {
  count = var.instance_count

  ami           = data.aws_ami.ubuntu_ami_id.id
  instance_type = var.instance_type

  # Distribute instances between private subnets
  subnet_id = element(
    [
      aws_subnet.private_subnet_1.id,
      aws_subnet.private_subnet_2.id
    ],
    count.index % 2
  )

  vpc_security_group_ids = [
    aws_security_group.aws_sg.id
  ]

  associate_public_ip_address = false

  # SSH key removed: we will use AWS Systems Manager

  root_block_device {
    volume_type = "gp3"
    volume_size = var.volume_size
    encrypted   = true
  }

  metadata_options {
    http_tokens = "required"
  }

  user_data = <<-EOF
    #!/bin/bash
    set -eux

    apt-get update -y
    apt-get install -y nginx

    systemctl enable nginx
    systemctl start nginx

    echo "<h1>${var.environment} Website Server</h1>" \
      > /var/www/html/index.html
  EOF

  tags = {
    Name        = "${var.environment}-WebServer-${count.index + 1}"
    Environment = var.environment
  }
}
