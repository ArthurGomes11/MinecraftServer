# # resource "aws_eip" "mc_elastic_ip" {
# #   instance = aws_instance.mc_ec2.id
# # }

# resource "aws_eip" "mc_ngw_eip_1a" {
#   domain = "vpc"
#   tags = merge(local.tags, {
#     Name = "${var.mc_name}_eip_ngw"
#   })
# }
# resource "aws_eip" "mc_ngw_eip_1b" {
#   domain = "vpc"
#   tags = merge(local.tags, {
#     Name = "${var.mc_name}_eip_ngw"
#   })
# }

