terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    region = "ap-south-1"   
    dynamodb_table = "terraform-lock-table"
    bucket = "03-custom-vpc-dev-bucket"
    key = "03-custom-vpc/terraform.tfstate"
    use_path_style = true
  }
}