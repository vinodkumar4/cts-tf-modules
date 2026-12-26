/**
 * Creates an VPC with private and public subnets in a configurable amount of AZs.
 */
data "aws_availability_zones" "all" {}

resource "aws_vpc" "main" {
  cidr_block = var.cidr_block

  tags = merge(
    {
      "Name" = var.name
    },
    local.tags
  )
}
