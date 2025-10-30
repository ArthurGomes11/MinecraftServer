# resource "aws_nat_gateway" "mc_ngw_1a" {
#   # allocation_id = aws_eip.mc_ngw_eip_1a.id
#   subnet_id = aws_subnet.mc_subnet_public_1a.id
#   tags = {
#     Name = "${var.mc_name}_ngw_1a"
#   }
# }

# resource "aws_nat_gateway" "mc_ngw_1b" {
#   #allocation_id = aws_eip.mc_ngw_eip_1b.id
#   subnet_id = aws_subnet.mc_subnet_public_1b.id
#   tags = {
#     Name = "${var.mc_name}_ngw_1b"
#   }
# }

resource "aws_route_table" "mc_route_table_pv" {
  vpc_id = aws_vpc.mc_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.mc_igw.id
  }

  tags = {
    Name = "${var.mc_name}_pv_route-table"
  }
}
