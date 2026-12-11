variable "aws_region" {
  description = "AWS region for project resources"
  type        = string
  default     = "ap-southeast-1"
}

variable "project_name" {
  description = "Name prefix for project resources"
  type        = string
  default     = "devops"
}

variable "owner_name" {
  description = "Student identifier name"
  type        = string
  default     = "sityhelimi"
}

variable "vpc_cidr" {
  description = "CIDR block for devops-vpc"
  type        = string
  default     = "10.0.0.0/24"
}

variable "public_subnet_cidr" {
  description = "CIDR block for public subnet"
  type        = string
  default     = "10.0.0.0/25"
}

variable "private_subnet_cidr" {
  description = "CIDR block for private subnet"
  type        = string
  default     = "10.0.0.128/25"
}

variable "web_private_ip" {
  description = "Private IP for web server in public subnet"
  type        = string
  default     = "10.0.0.5"
}

variable "controller_private_ip" {
  description = "Private IP for Ansible controller in private subnet"
  type        = string
  default     = "10.0.0.135"
}

variable "monitoring_private_ip" {
  description = "Private IP for monitoring server in private subnet"
  type        = string
  default     = "10.0.0.136"
}

variable "instance_type" {
  description = "EC2 instance type for the three servers"
  type        = string
  default     = "t3.micro"
}

variable "admin_ssh_cidr" {
  description = "Authorized /32 CIDR allowed SSH port 22 on public security group"
  type        = string
  default     = "103.232.219.46/32"
}

variable "ecr_repo_name" {
  description = "Name of Amazon ECR repository"
  type        = string
  default     = "devops-bootcamp-ship-sityhelimi"
}
