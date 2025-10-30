resource "aws_subnet" "mc_subnet_public_1a" {
  vpc_id                  = aws_vpc.mc_vpc.id
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, 1)
  availability_zone       = "${data.aws_region.current.name}a"
  map_public_ip_on_launch = true
  tags = {
    Name = "${var.mc_name}_subnet_pb_1a"
  }
}

# resource "aws_subnet" "mc_subnet_public_1b" {
#   vpc_id                  = aws_vpc.mc_vpc.id
#   cidr_block              = cidrsubnet(var.vpc_cidr, 8, 2)
#   availability_zone       = "${data.aws_region.current.name}b"
#   map_public_ip_on_launch = true
#   tags = {
#     Name = "${var.mc_name}_subnet_pb_1b"
#   }
# }

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.mc_subnet_public_1a.id
  route_table_id = aws_route_table.mc_route_table_pb.id
}
# resource "aws_route_table_association" "b" {
#   subnet_id      = aws_subnet.mc_subnet_public_1b.id
#   route_table_id = aws_route_table.mc_route_table_pb.id
# }