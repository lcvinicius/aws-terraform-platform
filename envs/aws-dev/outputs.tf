output "vpc_id" {
  description = "ID of the dev VPC."
  value       = module.network.vpc_id
}

output "availability_zones" {
  description = "Availability Zones spanned by the dev network."
  value       = module.network.availability_zones
}

output "public_subnet_ids" {
  description = "Public subnet IDs in aws-dev."
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs in aws-dev."
  value       = module.network.private_subnet_ids
}

output "app_security_group_id" {
  description = "Application security group ID in aws-dev."
  value       = module.network.app_security_group_id
}

output "nat_gateway_enabled" {
  description = "Confirms FinOps status of NAT Gateway in aws-dev."
  value       = module.network.nat_gateway_enabled
}
