resource "aws_route_table" "DemoProdPublicRoute" {
  vpc_id = aws_vpc.ProdDemoVpc.id
  tags = {
    "Name" = "${var.vpc_name}-Public-Route"
  }
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.ProdDemoIGW.id
  }
  depends_on = [aws_subnet.DemoProdPrivateSubnets]
}

resource "aws_route_table" "DemoProdPrivateRoute" {
  vpc_id = aws_vpc.ProdDemoVpc.id
  tags = {
    "Name" = "${var.vpc_name}-Private-Route"
  }
  depends_on = [aws_route_table_association.DemoProdPublicRouteAssociate]
}
resource "aws_route_table_association" "DemoProdPublicRouteAssociate" {
  count          = length(var.Public_Subnet_Cidr)
  route_table_id = aws_route_table.DemoProdPublicRoute.id
  subnet_id      = element(aws_subnet.DemoProdPublicSubnets.*.id, count.index)
  depends_on     = [aws_route_table.DemoProdPublicRoute]
}

resource "aws_route_table_association" "DemoProdPrivateRouteAssociate" {
  count          = length(var.Private_Subnet_Cidr)
  route_table_id = aws_route_table.DemoProdPrivateRoute.id
  subnet_id      = element(aws_subnet.DemoProdPrivateSubnets.*.id, count.index)
  depends_on     = [aws_route_table.DemoProdPrivateRoute]
}
