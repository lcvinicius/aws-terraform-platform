variable "project_name" {
  description = "Base project name used to prefix network resources."
  type        = string
}

variable "environment" {
  description = "Deployment environment name (e.g., dev, staging, prod, local)."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod", "local"], var.environment)
    error_message = "environment must be one of: dev, staging, prod, local."
  }
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block (e.g., 10.0.0.0/16)."
  }
}

variable "az_count" {
  description = "Number of Availability Zones to span for High Availability."
  type        = number
  default     = 2

  validation {
    condition     = var.az_count >= 2 && var.az_count <= 3
    error_message = "az_count must be between 2 and 3 to ensure Multi-AZ High Availability."
  }
}

variable "public_subnet_cidrs" {
  description = "List of IPv4 CIDR blocks for public subnets (one per AZ)."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "List of IPv4 CIDR blocks for private subnets (one per AZ)."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "enable_nat_gateway" {
  description = "FinOps toggle: set to true only when private workloads need outbound internet via NAT Gateway (~$32/month)."
  type        = bool
  default     = false
}

variable "app_port" {
  description = "Application TCP port allowed inside the app security group."
  type        = number
  default     = 8080
}

variable "tags" {
  description = "Additional custom tags merged onto all network resources."
  type        = map(string)
  default     = {}
}
