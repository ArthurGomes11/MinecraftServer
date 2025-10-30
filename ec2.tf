resource "aws_instance" "mc_ec2" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t2.small"
  subnet_id                   = aws_subnet.mc_subnet_public_1a.id
  associate_public_ip_address = true
  vpc_security_group_ids = [aws_security_group.mc_sg.id]
  iam_instance_profile = aws_iam_instance_profile.mc_s3_profile.name
  user_data = "${file("user_data.sh")}"

  tags = merge(local.tags, {
    Name = "${var.mc_name}_server"
  })
  volume_tags = local.tags

}

