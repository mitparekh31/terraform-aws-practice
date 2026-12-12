module "vpc" {
  source = "./modules/network"


  project_name  = "03-custom-vpc"
  vpc_cidr      = "10.0.0.0/16"
  environment   = "dev"
  instance_type = "t3.micro"
  aws_ami_id    = "ami-03db9d0d2480429f1"

  availability_zones = ["ap-south-1a", "ap-south-1b"]
  private_subnets    = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets     = ["10.0.101.0/24", "10.0.102.0/24"]

  enable_nat_gateway = true
  enable_vpn_gateway = true

}
