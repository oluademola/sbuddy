output "public_instance_id" {
  description = "Public EC2 instance ID"
  value       = aws_instance.public_vm.id
}

output "public_instance_public_ip" {
  description = "Public EC2 instance public IP"
  value       = aws_instance.public_vm.public_ip
}

output "private_instance_id" {
  description = "Private EC2 instance ID"
  value       = aws_instance.private_vm.id
}

output "private_instance_private_ip" {
  description = "Private EC2 instance private IP"
  value       = aws_instance.private_vm.private_ip
}