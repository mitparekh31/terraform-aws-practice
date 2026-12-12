variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project identifier"
  type        = string
  default     = "terraform-vpc-lab"
}

# variable "environment" {
#   description = "Deployment environment"
#   type        = string
# }

variable "vpc_cidr" {
  description = "IPv4 CIDR for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "enable_nat_gateway" {
  description = "Whether to create a public NAT Gateway"
  type        = bool
  default     = false
}

