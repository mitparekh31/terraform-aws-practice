resource "aws_vpc" "main" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "${var.environment}-vpc"
  }
}

resource "aws_subnet" "public" {
  count                   = 2
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnets[count.index]
  availability_zone       = var.availability_zones[count.index]

  tags = {
    Name = "${var.environment}-public-subnet-${count.index + 1}"
  } 
}


resource "aws_subnet" "private" {
  count                   = 2
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.private_subnets[count.index]
  availability_zone       = var.availability_zones[count.index]

  tags = {
    Name = "${var.environment}-private-subnet-${count.index + 1}"
  } 
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

    tags = {
        Name = "${var.environment}-internet-gateway"
    }       
}

resource "aws_nat_gateway" "my_nat_gateway" {
    allocation_id = aws_eip.nat_eip.id
    subnet_id     = aws_subnet.public[0].id

    tags = {
        Name = "${var.environment}-nat-gateway"
    }       
}

resource "aws_route_table" "my_public_route_table" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

    tags = {
        Name = "${var.environment}-public-route-table"
    }       
}

resource "aws_eip" "nat_eip" {
  domain = "vpc" # Tells AWS to allocate this IP inside our VPC architecture

  tags = {
    Name = "${var.environment}-nat-eip"
  }
}


resource "aws_route_table" "my_private_route_table" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id  = aws_nat_gateway.my_nat_gateway.id
  }

    tags = {
        Name = "my_private_route_table"
    }       
}       



resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public[0].id
  route_table_id = aws_route_table.my_public_route_table.id
}

resource "aws_route_table_association" "private" {
  subnet_id      = aws_subnet.private[0].id
  route_table_id = aws_route_table.my_private_route_table.id
}

resource "tls_private_key" "terraform_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "terraform_key" {
  key_name = "terraform-aws-key"

  public_key = tls_private_key.terraform_key.public_key_openssh

  tags = {
    Name      = "terraform-aws-key-for-custom-vpc-creation"
    ManagedBy = "Terraform"
  }
}

resource "local_sensitive_file" "private_key" {
  filename = "${path.root}/${var.environment}-terraform-aws-key.pem"

  content = tls_private_key.terraform_key.private_key_pem

  file_permission = "0600"
}

resource "aws_security_group" "web_sg" {
  name        = "${var.environment}-sg-for-custome-vpc"
  description = "Security group for web server"
  vpc_id      = aws_vpc.main.id
  
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  ingress {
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

resource "aws_instance" "web" {
  ami           = var.aws_ami_id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.public[0].id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = aws_key_pair.terraform_key.key_name


user_data = <<-EOF
        #!/bin/bash
        apt-get update -y       
        apt-get install nginx -y 
        systemctl enable nginx
        systemctl start nginx
        echo "Hello from Custom VPC EC2!" > /var/www/html/index.html
    EOF

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  tags = {
    Name = "${var.environment}-web-instance"
  }
}

resource "aws_s3_bucket" "s3_bucket" {
  bucket = "${var.project_name}-${var.environment}-bucket"

  tags = {
    Name        = "${var.project_name}-${var.environment}-bucket"
    Environment = var.environment
    ManagedBy   = "Terraform"
  } 
}

resource "aws_s3_bucket_versioning" "s3_bucket_versioning" {
  bucket = aws_s3_bucket.s3_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_dynamodb_table" "my-dynamodb-table" {
  name           = "terraform-lock-table" 
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockID"

    attribute {
        name = "LockID"
        type = "S"
    }

  tags = {
    Name        = "${var.environment}-terraform-state-lock-table"
    Environment = "dev"
  }
}

