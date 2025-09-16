resource "aws_security_group" "DemoProdSG" {
  name   = "Web-Sg"
  vpc_id = aws_vpc.ProdDemoVpc.id
  dynamic "ingress" {
    for_each = local.ingress_rules1
    content {
      description = ingress.value.description
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]

    }
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  depends_on = [aws_route_table_association.DemoProdPrivateRouteAssociate]
}