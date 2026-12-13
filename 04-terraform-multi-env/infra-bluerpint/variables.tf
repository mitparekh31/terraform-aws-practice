variable "environment" {
  description = "Environment name"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for the EC2 instance"
  type        = list(string)
}

variable "vpc_cidr_block" {
  description = "VPC CIDR block"
  type        = string
}

variable "instance_count" {
  description = "instace count"
  type        = number
}

variable "public_subnet" {
  description = "vpc public subnet 1"
  type        = list(string)
}

variable "private_subnet" {
  description = "vpc private subnet 1"
  type        = list(string)
}

variable "aws_eip" {
  description = "elastic IP for NAT gateway"
  type        = list(string)
}

variable "volume_size" {
  description = "Size of the root volume in GB"
  type        = number
}

# variable "vpc_zone_identifier" {
#   description = "ec2-in-different-az-subnets"
#   type        = list(string)
# }