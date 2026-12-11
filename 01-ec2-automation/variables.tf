variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
}

variable "instance_type" {
  description = "The instance type for the EC2 instance"
  type        = string
  default     = "t3.micro"
}

variable "environment" {
  description = "The environment to deploy resources in"
  type        = string
  default     = "dev"

}
