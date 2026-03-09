variable "aws_region" {
  description = "AWS region where resources will be deployed"
  type        = string
  default     = "eu-west-1"
}

variable "project_name" {
  description = "Project name used as a prefix for resources"
  type        = string
  default     = "sbuddy"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "availability_zone" {
  description = "Availability zone for the subnets"
  type        = string
  default     = "eu-west-1a"
}

variable "allowed_ingress_ip" {
  description = "Single public IP allowed to access the public VM in CIDR notation"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.allowed_ingress_ip))
    error_message = "allowed_ingress_ip must be a valid CIDR block, for example 123.4.567.89/32."
  }
}

variable "instance_type" {
  description = "EC2 instance type for both VMs"
  type        = string
  default     = "t3.micro"
}

variable "public_key_path" {
  description = "Path to the local SSH public key"
  type        = string
}

variable "ssh_key_name" {
  description = "Name of the AWS key pair to create"
  type        = string
  default     = "aws-sbuddy-key"
}