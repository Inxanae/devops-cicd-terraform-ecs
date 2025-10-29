# Use the existing default VPC
data "aws_vpc" "default" {
  default = true
}

# Get the default subnets of that VPC
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Output values for reference
output "default_vpc_id" {
  value = data.aws_vpc.default.id
}

output "default_subnets" {
  value = data.aws_subnets.default.ids
}
