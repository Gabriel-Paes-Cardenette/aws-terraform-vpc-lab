# AWS Terraform VPC Lab

![Terraform](https://img.shields.io/badge/Terraform-v1.x-623CE4?logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-VPC-FF9900?logo=amazonaws&logoColor=white)
![Infrastructure as Code](https://img.shields.io/badge/Infrastructure_as_Code-IaC-blue)

Projeto de Infraestrutura como Código (IaC) utilizando Terraform para provisionar uma infraestrutura completa na AWS.

---

# 🎯 Objetivo

Este projeto demonstra como criar uma infraestrutura de rede na AWS utilizando Terraform.

A infraestrutura provisionada inclui:

- Amazon VPC
- Public Subnet
- Internet Gateway
- Route Table
- Route Table Association
- Security Group
- Amazon EC2

Todo o ambiente foi criado automaticamente utilizando Infrastructure as Code (IaC).

---

# 🏗 Arquitetura

```text
                Internet
                    │
                    ▼
          Internet Gateway
                    │
                    ▼
          Route Table (0.0.0.0/0)
                    │
                    ▼
             Public Subnet
                    │
                    ▼
          Security Group
             │
             ▼
          EC2 Instance
```

---

# ☁ Serviços AWS utilizados

- Amazon VPC
- Amazon EC2
- Amazon Subnet
- Internet Gateway
- Route Table
- Security Groups
- AWS IAM
- AWS CLI

---

# ⚙ Recursos Terraform

Este projeto cria automaticamente:

- VPC
- Public Subnet
- Internet Gateway
- Route Table
- Route Table Association
- Security Group
- EC2 Instance

---

# 🚀 Fluxo Terraform

```bash
terraform init

terraform plan

terraform apply

terraform destroy
```

---

# 📸 Capturas de tela

## Terraform Init

<p align="center">
<img src="screenshots/terraform-init.png" width="900">
</p>

---

## Terraform Plan

<p align="center">
<img src="screenshots/terraform-plan.png" width="900">
</p>

---

## Terraform Apply

<p align="center">
<img src="screenshots/terraform-apply-success.png" width="900">
</p>

---

## Amazon VPC

<p align="center">
<img src="screenshots/aws-vpc-created.png" width="900">
</p>

---

## Public Subnet

<p align="center">
<img src="screenshots/aws-public-subnet.png" width="900">
</p>

---

## Internet Gateway

<p align="center">
<img src="screenshots/aws-internet-gateway.png" width="900">
</p>

---

## Route Table

<p align="center">
<img src="screenshots/aws-route-table.png" width="900">
</p>

---

## Security Group

<p align="center">
<img src="screenshots/aws-security-group.png" width="900">
</p>

---

## EC2 Running

<p align="center">
<img src="screenshots/aws-ec2-running.png" width="900">
</p>

---

## Terraform Destroy

<p align="center">
<img src="screenshots/terraform-destroy-success.png" width="900">
</p>

---

# 📚 Conceitos praticados

- Infrastructure as Code (IaC)
- Terraform Providers
- Terraform Resources
- AWS Networking
- Amazon VPC
- Public Subnets
- Internet Gateway
- Route Tables
- Security Groups
- Amazon EC2
- Provisionamento automatizado
- Gerenciamento de infraestrutura

---

# 🎯 Habilidades desenvolvidas

- Terraform
- AWS Networking
- Amazon VPC
- EC2
- Git
- GitHub
- Infrastructure as Code
- Cloud Computing

---

# 📂 Estrutura do projeto

```text
aws-terraform-vpc-lab/
│
├── screenshots/
├── diagrams/
├── provider.tf
├── variables.tf
├── outputs.tf
├── main.tf
├── README.md
└── .gitignore
```

---

# 📖 Aprendizados

Durante este laboratório foram praticados conceitos fundamentais de redes na AWS utilizando Terraform.

Além da criação da infraestrutura, foi realizado todo o ciclo de vida do ambiente:

- Provisionamento
- Validação no Console AWS
- Destruição completa da infraestrutura utilizando Terraform

Essa abordagem segue boas práticas de Infrastructure as Code e evita custos desnecessários em ambientes de laboratório.

---

# 🚀 Próximos projetos

- Terraform + Application Load Balancer
- Terraform + Auto Scaling
- Terraform + RDS
- Terraform + S3 Backend
- Terraform Modules