output "nat_gatway_output_id" {
    value = aws_eip.nat_gateway.this[*].id
}