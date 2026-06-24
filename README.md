# terraform-portfolio

A portfolio web page served by an EC2 instance inside a fully Terraform-provisioned VPC.

## Architecture
- VPC (10.0.0.0/16) with public subnet (10.0.1.0/24)
- Internet Gateway and route table for public access
- Security Group allowing HTTP (80) and SSH (22) inbound
- EC2 t2.micro instance running Apache httpd with portfolio HTML

## Commands
- `terraform init` - Initialize project and download providers
- `terraform plan` - Preview infrastructure changes
- `terraform apply` - Deploy infrastructure
- `terraform destroy` - Tear down all resources

## AWS to Azure Translation
| AWS | Azure Equivalent |
|-----|------------------|
| VPC | Virtual Network |
| Subnet | Subnet |
| Security Group | Network Security Group |
| EC2 | Virtual Machine |
| Internet Gateway | Internet routing (built into Azure VNets) |
| Terraform | Terraform or Bicep |
| AWS CLI | Azure CLI or PowerShell |