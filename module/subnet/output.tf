output "public_subnet" {
  value = aws_subnet.public_subnet[*].id
}

output "private_subnets" {
  value = aws_subnet.private_subnet[*].id
}

output "private_route_tables" {
  value = aws_route_table.private[*].id
}