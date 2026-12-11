variable "aws_region" {
  description = "AWS region for the dev environment (restricted to us-east-2 by AWS Free Plan SCP)."
  type        = string
  default     = "us-east-2"
}

variable "aws_profile" {
  description = "Optional AWS CLI profile name. Leave null when using AWS_PROFILE or GitHub Actions OIDC."
  type        = string
  default     = null
}

variable "project_name" {
  description = "Base name used for resource naming and tagging."
  type        = string
  default     = "aws-terraform-platform"
}

variable "environment" {
  description = "Deployment environment identifier."
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the dev VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "enable_nat_gateway" {
  description = "FinOps guard: keep false in dev to avoid ~$32/month idle NAT Gateway charges."
  type        = bool
  default     = false
}
