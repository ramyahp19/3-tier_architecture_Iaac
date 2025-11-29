variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "three-tier-app"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/24"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.0.0.0/25"
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.0.0.128/25"
}

variable "availability_zone" {
  type    = string
  default = "ap-south-1a"
}

variable "app_server_ami" {
  type    = string
  default = "ami-0c2af51e265bd5e0e" # Ubuntu 22.04 LTS
}

variable "db_server_ami" {
  type    = string
  default = "ami-0c2af51e265bd5e0e"
}

variable "app_server_instance_type" {
  type    = string
  default = "t2.micro"
}

variable "db_server_instance_type" {
  type    = string
  default = "t2.micro"
}

variable "key_pair_name" {
  type        = string
  description = "Your EC2 key pair name"
}
