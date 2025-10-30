# Projeto: Servidor de Minecraft na AWS com Terraform

Este projeto utiliza o Terraform para provisionar e configurar automaticamente um servidor de Minecraft na nuvem da AWS. A infraestrutura é definida como código, permitindo implantação, alteração e destruição de forma reprodutível.

O servidor é configurado para baixar e instalar dependências (como `openjdk-17-jre-headless`), baixar o JAR do servidor Minecraft, aceitar o EULA e iniciar o servidor.

O projeto também inclui configurações **opcionais** (atualmente presentes nos arquivos de configuração) para provisionar um bucket S3 e dar permissão à instância EC2 para baixar arquivos (como `mods.zip`) desse bucket durante a inicialização.

## Arquitetura da Infraestrutura

A infraestrutura criada por este projeto consiste nos seguintes componentes principais:

### 1\. Rede (VPC)

  * **VPC** (`aws_vpc.mc_vpc`): Uma VPC dedicada para isolar os recursos do servidor.
  * **Sub-rede Pública** (`aws_subnet.mc_subnet_public_1a`): Provisionada para a instância.
  * **Internet Gateway** (`aws_internet_gateway.mc_igw`): Anexado à VPC para permitir a comunicação com a internet.
  * **Tabela de Rotas** (`aws_route_table.mc_route_table_pb`): Direciona todo o tráfego da sub-rede (`0.0.0.0/0`) para o Internet Gateway.

### 2\. Servidor (EC2)

  * **Instância EC2** (`aws_instance.mc_ec2`): Do tipo `t2.small`, lançada na sub-rede pública.
  * **AMI:** Utiliza a AMI mais recente do Ubuntu 22.04 (Jammy), conforme definido em `data.tf`.
  * **IP Público:** Recebe um endereço IP público automaticamente (`associate_public_ip_address = true`).
  * **Script de Inicialização (`user_data.sh`):** Executado na primeira inicialização da instância para configurar o servidor. O script realiza as seguintes tarefas:
    1.  Atualiza pacotes e instala `openjdk-17-jre-headless`, `screen`, `awscli` e `unzip`.
    2.  Baixa o `server.jar` oficial do Minecraft via `curl`.
    3.  Aceita o EULA (`echo "eula=true" > eula.txt`).
    4.  Define `online-mode=false` no arquivo `server.properties`.
    5.  Cria e executa um script `start.sh` para iniciar o servidor.
    6.  *(Opcional)*: O script também tenta baixar e descompactar `mods.zip` de um bucket S3 (`aws s3 cp s3://mc-servidor-bucket-arthur-1234/mods.zip ...`).

### 3\. Segurança (Security Group & IAM)

  * **Security Group** (`aws_security_group.mc_sg`): Atua como um firewall para a instância EC2. Ele permite tráfego de entrada (inbound) nas portas:
      * **Porta 25565 (TCP):** Porta padrão do Minecraft (aberta para `0.0.0.0/0`).
      * **Porta 22 (TCP):** Para acesso SSH (aberta para `0.0.0.0/0`).
  * **IAM (Opcional: Acesso ao S3):** Os arquivos `iam.tf` e `bucket.tf` definem recursos para permitir que a instância EC2 acesse um bucket S3. Se esta funcionalidade for usada, o Terraform cria:
      * Uma Política IAM (`aws_iam_policy.mc_s3_policy`) para permitir a leitura do bucket.
      * Uma Função IAM (`aws_iam_role.mc_ec2_role`) que a EC2 pode assumir.
      * Um Perfil de Instância (`aws_iam_instance_profile.mc_s3_profile`) para anexar a função à EC2.

## Descrição dos Arquivos

| Arquivo | Propósito |
| :--- | :--- |
| `provider.tf` | Configura o provedor AWS, definindo a região (`us-east-1`) e o perfil de credenciais (`arthur`). |
| `variables.tf` | Declara variáveis de entrada do projeto, como `mc_name`, `vpc_cidr` e `aws_profile`. |
| `locals.tf` | Define tags locais (como `CostCenter` e `Project`) que são aplicadas à maioria dos recursos. |
| `data.tf` | Busca fontes de dados externas, como a AMI mais recente do Ubuntu 22.04. |
| `vpc.tf` | Define o recurso `aws_vpc`. |
| `igw.tf` | Define o `aws_internet_gateway` e a tabela de rotas pública principal (`mc_route_table_pb`). |
| `public.tf` | Define a sub-rede pública (`mc_subnet_public_1a`) e sua associação com a tabela de rotas. |
| `sg.tf` | Define o `aws_security_group` (`mc_sg`) com as regras de firewall (portas 22 e 25565). |
| `ec2.tf` | Define o recurso principal, a `aws_instance` (`mc_ec2`), que hospedará o servidor. |
| `user_data.sh`| Script Bash que automatiza a instalação e configuração do servidor Minecraft na instância. |
| `outputs.tf` | Declara as saídas do projeto, notavelmente o IP público do servidor (`minecraft_server_ip`). |
| `iam.tf` | *(Opcional)* Define os recursos de IAM (política, função, perfil) para acesso ao S3. |
| `bucket.tf` | *(Opcional)* Define o `aws_s3_bucket` e o `aws_s3_object` para o upload do `mods.zip`. |
| `ngw.tf` | Contém recursos comentados (ex: `aws_route_table.mc_route_table_pv`) que não estão sendo usados. |
| `.gitignore` | Especifica arquivos a serem ignorados pelo Git (ex: `.terraform`, `.tfstate`, `.env`). |
| `.env` | Arquivo (ignorado pelo Git) para definir variáveis de ambiente, como `TF_VAR_aws_profile`. |
| `.terraform.lock.hcl`| Arquivo de bloqueio que registra a versão exata do provedor (AWS `~> 5.0`). |
| `terraform.tfstate*` | Arquivos de estado do Terraform (o atual e um backup) que rastreiam os recursos criados. |

*(Nota: O arquivo `eip.tf`, que continha definições de Elastic IP comentadas, foi omitido desta documentação conforme solicitado.)*

## Pré-requisitos

  * **Terraform** instalado (o estado de backup indica o uso da v1.13.1).
  * **AWS CLI** instalada e configurada com um perfil de credenciais (nomeado `arthur`, conforme `provider.tf` e `.env`).
  * *(Opcional)* Se a funcionalidade do S3 for utilizada, um arquivo `mods.zip` deve existir no diretório `assets/mods/`.

## Como Usar

1.  **Inicializar o Terraform:**

    ```bash
    terraform init
    ```

    *(Isso baixará o provedor AWS na versão correta, conforme especificado em `.terraform.lock.hcl`).*

2.  **Planejar a Implantação:**

    ```bash
    terraform plan --auto-approve
    ```

    *(Isso mostrará todos os recursos que o Terraform criará, alterará ou destruirá).*

3.  **Aplicar a Configuração (Criar a Infraestrutura):**

    ```bash
    terraform apply --auto-approve
    ```

    *(Confirme com `yes` quando solicitado. O Terraform provisionará a VPC, EC2 e demais recursos. O script `user_data.sh` será executado automaticamente na inicialização da EC2).*

4.  **Obter o IP do Servidor:**
    *Após a conclusão, o Terraform exibirá o IP público nos outputs, conforme definido em `outputs.tf`:*


    Outputs:
    ![Ip server](./assets/ip_server.jpg)
   
5.  **Adicionar o Servidor no minecraft:**
    *Após copiar o ip deve abrir o minecraft e ir em multijogador adicionar `server`:*

    ![Ip server](./assets/add_server.jpg)

    *Após clicar em adicionar deve colocar o ip que copiou junto com a porta do server:*
    ![Ip server](./assets/ip_add.jpg)

5.  **Destruir a Infraestrutura:**
    *Para desligar e excluir todos os recursos criados (e evitar custos):*

    ```bash
    terraform destroy --auto-approve
    ```