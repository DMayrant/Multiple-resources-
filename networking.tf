resource "aws_vpc" "main_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    project = local.project
    name    = local.project
  }
}
resource "aws_subnet" "public_subnet" {
  count      = var.subnet_count
  vpc_id     = aws_vpc.main_vpc.id
  cidr_block = "10.0.${count.index}.0/24" #for multiple subnets

  tags = {
    project = local.project
    name    = "${local.project}-${count.index}" #add ${count.index} to name 
  }
}

