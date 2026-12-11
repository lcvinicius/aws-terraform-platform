output "vpc_id" {
  description = "ID of the provisioned VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr_block" {
  description = "IPv4 CIDR block of the provisioned VPC."
  value       = aws_vpc.this.cidr_block
}

output "availability_zones" {
  description = "List of Availability Zones used by the network subnets."
  value       = local.azs
}

output "public_subnet_ids" {
  description = "IDs of the public subnets across Availability Zones."
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets across Availability Zones."
  value       = aws_subnet.private[*].id
}

output "app_security_group_id" {
  description = "ID of the least-privilege application security group."
  value       = aws_security_group.app.id
}

output "nat_gateway_enabled" {
  description = "Whether the NAT Gateway is enabled in this environment."
  value       = var.enable_nat_gateway
}
