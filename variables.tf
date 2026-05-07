variable "aws_region" {
  description = "Target AWS Region"
  type        = string
}

variable "environment" {
  description = "Deployment environment context"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the custom VPC"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance hardware specification"
  type        = string
}
