output "PublicSubnets" {
  value = aws_subnet.DemoProdPublicSubnets.*.id
}

output "PublicSubnets_1" {
  value = aws_subnet.DemoProdPublicSubnets.0.id
}

output "PublicSubnets_2" {
  value = aws_subnet.DemoProdPublicSubnets.1.id
}

output "PublicSubnets_3" {
  value = aws_subnet.DemoProdPublicSubnets.2.id
}
output "Public_Ip" {
  value = aws_instance.DemoProdPublicInstance.*.public_ip
}