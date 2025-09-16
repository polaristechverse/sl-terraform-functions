resource "aws_subnet" "DemoProdPublicSubnets" {
  count                   = length(var.Public_Subnet_Cidr)
  vpc_id                  = aws_vpc.ProdDemoVpc.id
  cidr_block              = element(var.Public_Subnet_Cidr, count.index)
  availability_zone       = element(var.az, count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-Public-Subnet-${count.index + 1}"
  }
  depends_on = [aws_internet_gateway.ProdDemoIGW]
}

resource "aws_subnet" "DemoProdPrivateSubnets" {
  count                   = length(var.Private_Subnet_Cidr)
  vpc_id                  = aws_vpc.ProdDemoVpc.id
  cidr_block              = element(var.Private_Subnet_Cidr, count.index)
  availability_zone       = element(var.az, count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-Private-Subnet-${count.index + 1}"
  }
  depends_on = [aws_subnet.DemoProdPublicSubnets]
}
