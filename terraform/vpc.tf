# Use the existing default VPC instead of creating a new one
data "aws_vpc" "default" {
  default = true
}

# Get the default subnets in your region
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Output the VPC and subnet details for use in other Terraform files
output "vpc_id" {
  value = data.aws_vpc.default.id
}

output "subnet_ids" {
  value = data.aws_subnets.default.ids
}
