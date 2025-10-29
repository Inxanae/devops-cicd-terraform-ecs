# ============================================
# Use existing default VPC and Subnets
# ============================================

# Get the default VPC that already exists in your AWS account
data "aws_vpc" "default" {
  default = true
}

# Get all default subnets inside that VPC
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Output the default VPC ID (for reference)
output "default_vpc_id" {
  description = "ID of the default VPC"
  value       = data.aws_vpc.default.id
}

# Output the list of default subnet IDs (for reference)
output "default_subnets" {
  description = "List of subnet IDs in the default VPC"
  value       = data.aws_subnets.default.ids
}
