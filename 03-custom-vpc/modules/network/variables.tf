variable "project_name" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "availability_zones" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}

variable "public_subnets" {
  type = list(string)
}

variable "enable_nat_gateway" {
  type    = bool
 default = false
}

variable "enable_vpn_gateway" {
  type    = bool
 default = false
}

variable "environment" {
  type    = string
}

variable "instance_type" {
  type    = string
}

variable "aws_ami_id" {
  type    = string
}
