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

variable "aws_default_root_storage_size" {
  description = "The default root storage size for the EC2 instance"
  type        = number
}

variable "aws_key_name" {
  type = string
}