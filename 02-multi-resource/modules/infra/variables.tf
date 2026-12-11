variable "aws_key_name" {
  type        = string
  description = "The name of the existing AWS SSH key pair to access the EC2 instance"
}

# variable "aws_region" {
#   description = "The AWS region to deploy resources in"
#   type        = string
# }

variable "environment" {
  description = "The environment to deploy resources in"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, stage or prod."
  }
}

variable "instance_type" {
  description = "The instance type for the EC2 instance"
  type        = string
}

variable "aws_ami_id" {
  description = "The AWS AMI ID to use for the EC2 instance"
  type        = string
}

variable "aws_security_group_id" {
  description = "The AWS security group ID to use for the EC2 instance"
  type        = string
}

variable "aws_default_root_storage_size" {
  description = "The default root storage size for the EC2 instance"
  type        = number
  default     = 8  
}
