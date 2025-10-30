resource "aws_security_group" "mc_sg" {
  name   = "${var.mc_name}_sg"
  vpc_id = aws_vpc.mc_vpc.id
  tags   = local.tags
  ingress {
    from_port   = 25565
    to_port     = 25565
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  # Use apenas se for acessar a ec2 via ssh 
   ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Importante colocar seu ip para manter a segurança
  } 
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}