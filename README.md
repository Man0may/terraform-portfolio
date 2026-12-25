# Terraform Portfolio Web Server

A small AWS network and web server for my portfolio site, defined entirely in Terraform. One command builds all of it, and one command removes it.

![Terraform 1.15+](https://img.shields.io/badge/Terraform-1.15%2B-844FBA) ![AWS provider 6.x](https://img.shields.io/badge/AWS_provider-6.x-FF9900) ![AWS EC2 + VPC](https://img.shields.io/badge/AWS-EC2_%2B_VPC-FF9900) ![Amazon Linux 2023](https://img.shields.io/badge/Amazon_Linux-2023-FCC624) ![Apache httpd](https://img.shields.io/badge/Apache-httpd-D22128)

![The portfolio site's home page](images/site.jpg)

## Architecture

```mermaid
flowchart LR
    U([Visitor]) -- HTTP 80 --> IGW[Internet gateway]
    M([My IP only]) -- SSH 22 --> IGW
    subgraph VPC [VPC 10.0.0.0/16]
        subgraph SN [Public subnet 10.0.1.0/24]
            SG{{Security group}} --> EC2[EC2 t2.micro<br/>Apache]
        end
    end
    IGW --> SG
    EC2 ~~~ P[" "]:::hidden ~~~ Q[" "]:::hidden
    classDef hidden fill:none,stroke:none,color:transparent
```

- **Network:** a VPC with one public subnet, an internet gateway and a route table
- **Security:** anyone can reach the site on port 80, but SSH only works from one IP address
- **Server:** the latest Amazon Linux 2023 image, with Apache installed on first boot
- **Tags:** every resource is tagged with the project, environment and `ManagedBy = terraform`

## Files

| File | What it defines |
|---|---|
| `main.tf` | Terraform and provider versions, and shared tags |
| `networking.tf` | VPC, subnet, internet gateway and routes |
| `security.tf` | Security group and its rules |
| `compute.tf` | EC2 instance and Apache setup |
| `variables.tf` | Region, project name and your IP address |
| `outputs.tf` | Website URL, public IP and VPC ID |
| `template-site/` | The portfolio site's HTML, CSS and images |

## Run it

You need [Terraform](https://developer.hashicorp.com/terraform/install) 1.15 or newer and AWS credentials set up on your computer.

1. Create a file named `terraform.tfvars` with your public IP address. Git ignores this file.
   ```hcl
   my_ip = "203.0.113.10"
   ```
2. Build everything:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
3. Open the `website_url` that Terraform prints.
4. Remove everything when you're done, so AWS doesn't keep charging you:
   ```bash
   terraform destroy
   ```

**Note:** `terraform apply` sets up the server with Apache's default page. The files in `template-site/` have to be copied to `/var/www/html` separately.

## AWS to Azure

How the pieces of this project map to Azure:

| AWS | Azure |
|---|---|
| VPC | Virtual Network |
| Subnet | Subnet |
| Security group | Network Security Group |
| EC2 | Virtual Machine |
| Internet gateway | Built into Virtual Networks |
| AWS CLI | Azure CLI or PowerShell |

## Tech stack

Terraform, AWS (VPC, EC2), Amazon Linux, Apache, Bash

Site design adapted from [HTML5 UP](https://html5up.net).
