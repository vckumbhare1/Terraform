resource "aws_eip" "nat_gateway" {
  count = length(var.public_subnet)
  domain = "vpc"
}

resource "aws_nat_gateway" "this_is_my_nat_gateway" {
  count         = length(var.public_cidr_azs)
  allocation_id = aws_eip.nat_gateway[count.index].id
  subnet_id     = var.public_subnet[count.index]
}