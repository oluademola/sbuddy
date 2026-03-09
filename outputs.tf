output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = module.vpc.public_subnet_id
}

output "private_subnet_id" {
  description = "Private subnet ID"
  value       = module.vpc.private_subnet_id
}

output "public_instance_id" {
  description = "Public EC2 instance ID"
  value       = module.ec2.public_instance_id
}

output "public_instance_public_ip" {
  description = "Public IP address of the public EC2 instance"
  value       = module.ec2.public_instance_public_ip
}

output "private_instance_id" {
  description = "Private EC2 instance ID"
  value       = module.ec2.private_instance_id
}

output "private_instance_private_ip" {
  description = "Private IP address of the private EC2 instance"
  value       = module.ec2.private_instance_private_ip
}