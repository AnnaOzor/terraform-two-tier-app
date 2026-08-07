output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_1_id" {
  description = "ID of Public Subnet 1"
  value       = module.networking.public_subnet_1_id
}

output "public_subnet_2_id" {
  description = "ID of Public Subnet 2"
  value       = module.networking.public_subnet_2_id
}

output "private_subnet_1_id" {
  description = "ID of Private Subnet 1"
  value       = module.networking.private_subnet_1_id
}

output "private_subnet_2_id" {
  description = "ID of Private Subnet 2"
  value       = module.networking.private_subnet_2_id
}

output "instance_id" {
  description = "EC2 Instance ID"
  value       = module.compute.instance_id
}

output "instance_public_ip" {
  description = "EC2 Public IP"
  value       = module.compute.public_ip
}

output "website_url" {
  description = "Website URL"
  value       = module.compute.website_url
}

output "database_id" {
  description = "RDS Instance ID"
  value       = module.database.database_id
}

output "database_endpoint" {
  description = "RDS Endpoint"
  value       = module.database.database_endpoint
}