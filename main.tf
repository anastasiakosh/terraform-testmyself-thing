provider "aws" {
  region = var.aws_region

  default_tags {
    tags = var.project_metadata
  }
}

resource "aws_vpc" "main" {
  cidr_block           = var.network_config["vpc_cidr"] 
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_metadata.Environment}-vpc"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_metadata.Environment}-igw"
  }
}

resource "aws_subnet" "public" {
  vpc_id                 = aws_vpc.main.id
  cidr_block             = var.network_config["subnet_cidr"]
  map_public_ip_on_lunch = true

  tags = {
    Name = "${var.project_matadata.Environment}-public-subnet"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_route_table_association" "public_assos" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public_rt.id
}

data "aws-ami" "amazon_linx_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

resource "aws_security_group" "web_sg" {
  name        = "${var.project_metadata.Environment}-web-sg" 
  description = "Allow inbound SSH and HTTP traffic"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web" {
  ami             = data.aws_ami.amazon_linux_2.id
  instance_yupe   = lookup(var.instance_type, var.project_metadata.Environment, "t2.micro")
  subnet_id       = aws_subnet.public.id
  security_groups = [aws_security_group.web_sg.id]

  tags = {
    Name = "${var.project_metadata.Environment}-web-server"
  }
}
