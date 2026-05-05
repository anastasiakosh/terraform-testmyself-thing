variable "aws_region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "The deployment environment context"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "Underlying EC2 instance hardware type"
  type        = string
  default     = "t2.micro"
}
