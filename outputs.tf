output "minecraft_server_ip" {
  description = "O IP publico do servidor de Minecraft"
  value       = aws_instance.mc_ec2.public_ip
}