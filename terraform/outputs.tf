output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.main.id
}

output "instance_ids" {
  description = "IDs of EC2 instances"
  value       = aws_instance.webserver[*].id
}

output "instance_private_ips" {
  description = "Private IP addresses of EC2 instances"
  value       = aws_instance.webserver[*].private_ip
}

output "instance_public_ips" {
  description = "Public IP addresses of EC2 instances"
  value       = aws_instance.webserver[*].public_ip
}

output "private_key_path" {
  description = "Path to the private key file"
  value       = local_file.private_key.filename
}

output "key_name" {
  description = "EC2 Key Pair name"
  value       = aws_key_pair.main.key_name
}

output "webserver_instance_ids" {
  description = "IDs of webserver instances"
  value       = []
}

output "database_instance_ids" {
  description = "IDs of database instances"
  value       = []
}

output "webserver_private_ips" {
  description = "Private IP addresses of webserver instances"
  value       = []
}

output "database_private_ips" {
  description = "Private IP addresses of database instances"
  value       = []
}

output "webserver_public_ips" {
  description = "Public IP addresses of webserver instances"
  value       = []
}

output "project_environment" {
  description = "Project environment"
  value       = var.environment
}
