resource "aws_vpc" "ProdDemoVpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    "Name" = var.vpc_name
    "Env"  = var.env
  }
}

resource "aws_internet_gateway" "ProdDemoIGW" {
  vpc_id = aws_vpc.ProdDemoVpc.id
  tags = {
    "Name" = "${var.vpc_name}-IGW"
  }
  depends_on = [aws_vpc.ProdDemoVpc]
}