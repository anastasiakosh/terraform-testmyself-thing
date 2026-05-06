variable "aws_region" {
  description = "Target AWS region"
  type        = string
  default     = "us-east-1"  
}

variable "project_metadata" {
  description = "Standartizing tags for resource tracking"
  type = object({
    Environment = string
    Owner       = string
    Project     = string
  })
}

variable "network_config" {
  description = "CIDR blocks for the VPC and Subnet"
  type = map(string)
  default = {
    vpc_cidr    = "10.0.0.0/16" 
    subnet_cidr = "10.0.1.0/24"
  }
}

variable "instance_type" {
  description = "EC2 instance size map based on environment"
  type        = map(string)
  default = {
    dev  = "t2.micro"
    prod = "t3.medium" 
  }
}
