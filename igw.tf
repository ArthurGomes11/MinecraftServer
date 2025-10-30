resource "aws_internet_gateway" "mc_igw" {
  vpc_id = aws_vpc.mc_vpc.id

  tags = {
    Name = "${var.mc_name}_igw"
  }
}

resource "aws_route_table" "mc_route_table_pb" {
  vpc_id = aws_vpc.mc_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.mc_igw.id
  }

  tags = {
    Name = "${var.mc_name}_pb_route-table"
  }
}


