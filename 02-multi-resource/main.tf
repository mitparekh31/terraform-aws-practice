resource "tls_private_key" "terraform_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "terraform_key" {
  key_name = "terraform-aws-key"

  public_key = tls_private_key.terraform_key.public_key_openssh

  tags = {
    Name      = "terraform-aws-key"
    ManagedBy = "Terraform"
  }
}

resource "local_sensitive_file" "private_key" {
  filename = "${path.root}/terraform-aws-key.pem"

  content = tls_private_key.terraform_key.private_key_pem

  file_permission = "0600"
}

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

module "dev-build" {

  source = "./modules/infra"

  environment                   = "dev"
  instance_type                 = "t3.micro"
  aws_ami_id                    = data.aws_ami.ubuntu.id
  aws_key_name                  = aws_key_pair.terraform_key.key_name
  aws_default_root_storage_size = 8
}

module "staging-build" {

  source = "./modules/infra"

  environment                   = "staging"
  instance_type                 = "t3.micro"
  aws_ami_id                    = data.aws_ami.ubuntu.id
  aws_key_name                  = aws_key_pair.terraform_key.key_name
  aws_default_root_storage_size = 10
}

module "prod-build" {

  source = "./modules/infra"

  environment                   = "prod"
  instance_type                 = "t3.micro"
  aws_ami_id                    = data.aws_ami.ubuntu.id
  aws_default_root_storage_size = 20
  aws_key_name                  = aws_key_pair.terraform_key.key_name
}