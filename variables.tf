# Declaração da variável de ambiente que faltava
variable "env" {
  description = "Nome do ambiente (ex: dev, prod) para nomear os recursos."
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "Bloco CIDR para a VPC."
  type        = string
  default     = "10.0.0.0/16"
}


variable "aws_profile" {
  description = "Nome do perfil de credenciais da AWS a ser utilizado."
  type        = string
  default     = "default"
}

variable "mc_name" {
  description = "Dá o nome de mc"
  type        = string
  default     = "mc"
}