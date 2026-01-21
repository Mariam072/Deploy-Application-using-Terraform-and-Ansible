resource "aws_vpc" "manual" {
  # This is for import - add the actual attributes
  cidr_block = "10.0.0.0/16" # Replace with your VPC's CIDR

  tags = merge(local.common_tags, {
    Name = "${local.project_name}-vpc"
  })

  lifecycle {
    prevent_destroy = true
  }
}