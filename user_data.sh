#!/usr/bin/env bash
# ./user_data.sh - Instala as dependências necessárias
#
# Autor:      Arthur Henrike L.M Gomes
# Manutenção: Arthur Henrike L.M Gomes
#
# ------------------------------------------------------------------------ #
#  Este programa verifica e instala as dependências necessárias para o
#  início do servidor minecraft.
#
#  Exemplos:
#      $ sudo ./user_data.sh
#      Neste exemplo, o script será executado e, se alguma dependência
#      estiver faltando, ela será instalada automaticamente.
# ------------------------------------------------------------------------ #
# Histórico:
#
#   v1.0 30/10/2025, Arthur:
#       - Início do programa
#       - Conta com a funcionalidade de inciar as instalações de dependências
# ------------------------------------------------------------------------ #
# Testado em:
#   bash 5.2.37
# ------------------------------------------------------------------------ #

# ------------------------------- VARIÁVEIS ----------------------------------------- #


# ------------------------------------------------------------------------ #

# ------------------------------- TESTES ----------------------------------------- #
sleep 10

sudo apt update
sudo apt install -y openjdk-17-jre-headless screen awscli unzip
cd /home/ubuntu
aws s3 cp s3://mc-servidor-bucket-arthur-1234/mods.zip /home/ubuntu/mods.zip
unzip mods.zip
curl -O https://piston-data.mojang.com/v1/objects/84194a2f286ef7c14ed7ce0090dba59902951553/server.jar

echo "eula=true" > eula.txt
echo "online-mode=false" > server.properties

cat << 'EOT' > start.sh
#!/bin/bash
java -Xms524M -Xmx1524M -jar server.jar nogui
EOT
chmod +x start.sh
chown -R ubuntu:ubuntu /home/ubuntu/

sudo ./start.sh 
# ------------------------------------------------------------------------ #

# ------------------------------- FUNÇÕES ----------------------------------------- #
   

# ------------------------------------------------------------------------ #

# ------------------------------- EXECUÇÃO ----------------------------------------- #

# ------------------------------------------------------------------------ #
