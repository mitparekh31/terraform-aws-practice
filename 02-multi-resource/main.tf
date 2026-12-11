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

  environment           = "dev"
  instance_type         = "t3.micro"
  aws_ami_id            = data.aws_ami.ubuntu.id
  aws_key_name          = var.aws_key_name

}

module "staging-build" {

  source = "./modules/infra"

  environment           = "staging"
  instance_type         = "t3.medium"
  aws_ami_id            = data.aws_ami.ubuntu.id
  aws_key_name          = var.aws_key_name

}

module "prod-build" {

  source = "./modules/infra"

  environment                   = "prod"
  instance_type                 = "t3.large"
  aws_ami_id                    = data.aws_ami.ubuntu.id
  aws_default_root_storage_size = 20
  aws_key_name                  = var.aws_key_name

}