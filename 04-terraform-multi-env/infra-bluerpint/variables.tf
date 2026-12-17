# variable "environment" {
#   description = "Environment name"
#   type        = string
# }

# variable "instance_type" {
#   description = "EC2 instance type"
#   type        = string
# }

# variable "availability_zone" {
#   description = "Availability zone for the EC2 instance"
#   type        = list(string)
# }

# variable "vpc_cidr_block" {
#   description = "VPC CIDR block"
#   type        = string
# }

# variable "instance_count" {
#   description = "instace count"
#   type        = number
# }

# variable "public_subnet" {
#   description = "vpc public subnet 1"
#   type        = list(string)
# }

# variable "private_subnet" {
#   description = "vpc private subnet 1"
#   type        = list(string)
# }

# variable "volume_size" {
#   description = "Size of the root volume in GB"
#   type        = number
# }

# # variable "vpc_zone_identifier" {
# #   description = "ec2-in-different-az-subnets"
# #   type        = list(string)
# # }


variable "environment" {
  description = "Environment name"
  type        = string

  validation {
    condition = contains(
      ["development", "production"],
      var.environment
    )

    error_message = "Environment must be development or production."
  }
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "instance_count" {
  description = "Number of EC2 instances"
  type        = number

  validation {
    condition     = var.instance_count >= 1 && var.instance_count <= 4
    error_message = "Instance count must be between 1 and 4."
  }
}

variable "volume_size" {
  description = "Root EBS volume size in GB"
  type        = number

  validation {
    condition     = var.volume_size >= 8 && var.volume_size <= 100
    error_message = "Volume size must be between 8 and 100 GB."
  }
}

variable "availability_zone" {
  description = "AWS availability zones"
  type        = list(string)

  validation {
    condition     = length(var.availability_zone) == 2
    error_message = "Exactly two availability zones are required."
  }
}

variable "vpc_cidr_block" {
  description = "VPC IPv4 CIDR"
  type        = string
}

variable "public_subnet" {
  description = "Public subnet CIDR ranges"
  type        = list(string)

  validation {
    condition     = length(var.public_subnet) == 2
    error_message = "Exactly two public subnets are required."
  }
}

variable "private_subnet" {
  description = "Private subnet CIDR ranges"
  type        = list(string)

  validation {
    condition     = length(var.private_subnet) == 2
    error_message = "Exactly two private subnets are required."
  }
}
