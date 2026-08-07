# HUG Lagos/Ibadan Terraform Challenge – Week 3

## Project Overview

This project was completed as part of the **HashiCorp User Group (HUG) Lagos/Ibadan 30 Days Terraform Challenge – Week 3**.

The objective of Week 3 was to design and provision a secure, production-style **two-tier architecture on AWS** using Terraform, following Infrastructure as Code (IaC) and AWS networking best practices.

The infrastructure provisions:

- Custom Amazon VPC
- Two Public Subnets across different Availability Zones
- Two Private Subnets across different Availability Zones
- Internet Gateway
- NAT Gateway
- Elastic IP
- Public Route Table
- Private Route Table
- Route Table Associations
- Security Groups with least-privilege rules
- Amazon EC2 Web Server (Nginx)
- Amazon RDS MySQL Database (private)
- Remote Terraform State stored in Amazon S3
- Modular Terraform Architecture

---

# Architecture Overview

```
                         Internet
                             │
                     Internet Gateway
                             │
                    Public Route Table
                             │
          ┌──────────────────┴──────────────────┐
          │                                     │
 Public Subnet (AZ-1)                  Public Subnet (AZ-2)
          │                                     │
          │
     EC2 Web Server
        (Nginx)
          │
      Web Security Group
          │
      NAT Gateway
          │
     Private Route Table
          │
 ┌────────┴────────┐
 │                 │
Private Subnet 1   Private Subnet 2
      │                 │
      └────────┬────────┘
               │
         Amazon RDS MySQL
        (Not Publicly Accessible)
```

---

# Project Structure

```
terraform-two-tier-app/
│
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── terraform.tfvars.example
├── terraform.tfvars
├── README.md
├── user_data.sh
├── screenshots/
│
└── modules/
    ├── vpc/
    ├── networking/
    ├── security_groups/
    ├── compute/
    └── database/
```

---

# Module Responsibilities

## VPC Module

Creates:

- Amazon VPC

Outputs:

- VPC ID

---

## Networking Module

Creates:

- Two Public Subnets
- Two Private Subnets
- Internet Gateway
- Elastic IP
- NAT Gateway
- Public Route Table
- Private Route Table
- Four Route Table Associations

Outputs:

- Public Subnet IDs
- Private Subnet IDs

---

## Security Groups Module

Creates:

### Web Security Group

- HTTP (80) from anywhere
- SSH (22) only from my public IP

### Database Security Group

- MySQL (3306) only from the Web Security Group

Outputs:

- Web Security Group ID
- Database Security Group ID

---

## Compute Module

Creates:

- Latest Amazon Linux 2023 AMI
- EC2 Instance
- Nginx installation using user_data
- Static HTML webpage

Outputs:

- Instance ID
- Public IP
- Website URL

---

## Database Module

Creates:

- DB Subnet Group
- Amazon RDS MySQL Instance
- Private Database Deployment

Outputs:

- Database Endpoint
- Database Identifier

---

# Deployment Instructions

## 1. Clone the Repository

```bash
git clone https://github.com/AnnaOzor/terraform-two-tier-app.git

cd terraform-two-tier-app
```

---

## 2. Configure AWS Credentials

```bash
aws configure
```

Verify:

```bash
aws sts get-caller-identity
```

---

## 3. Create terraform.tfvars

```bash
cp terraform.tfvars.example terraform.tfvars
```

Update the variables as required.

Example:

```hcl
aws_region = "us-east-1"

project_name = "terraform-two-tier"

vpc_cidr = "10.0.0.0/16"

public_subnet_1_cidr = "10.0.1.0/24"
public_subnet_2_cidr = "10.0.2.0/24"

private_subnet_1_cidr = "10.0.3.0/24"
private_subnet_2_cidr = "10.0.4.0/24"

availability_zone_1 = "us-east-1a"
availability_zone_2 = "us-east-1b"

instance_type = "t3.micro"

key_name = "your-keypair"

my_ip = "YOUR_PUBLIC_IP/32"

allocated_storage = 20

db_instance_class = "db.t3.micro"

db_name = "terraformdb"

db_username = "admin"

db_password = "YourSecurePassword"
```

---

## 4. Initialize Terraform

```bash
terraform init
```

---

## 5. Format the Configuration

```bash
terraform fmt -recursive
```

---

## 6. Validate the Configuration

```bash
terraform validate
```

---

## 7. Review the Execution Plan

```bash
terraform plan -out=tfplan
```

---

## 8. Deploy the Infrastructure

```bash
terraform apply tfplan
```

---

## 9. View Outputs

```bash
terraform output
```

Example outputs include:

- VPC ID
- Public Subnet IDs
- Private Subnet IDs
- EC2 Instance ID
- Public IP
- Website URL
- Database Endpoint

---

## 10. Access the Website

Open the generated Website URL:

```
http://<EC2-Public-IP>
```

---

# Terraform Commands

```bash
terraform init

terraform fmt -recursive

terraform validate

terraform plan -out=tfplan

terraform apply tfplan

terraform output

terraform destroy
```

---

# Outputs

The project exposes the following Terraform outputs:

| Output | Description |
|---------|-------------|
| vpc_id | VPC ID |
| public_subnet_1_id | Public Subnet 1 |
| public_subnet_2_id | Public Subnet 2 |
| private_subnet_1_id | Private Subnet 1 |
| private_subnet_2_id | Private Subnet 2 |
| instance_id | EC2 Instance ID |
| instance_public_ip | EC2 Public IP |
| website_url | Web Application URL |
| database_endpoint | Amazon RDS Endpoint |
| database_id | RDS Instance Identifier |

---

# Screenshots

Include screenshots of:

## AWS VPC

```
screenshots/aws-vpc.png
```

---

## EC2 Instance

```
screenshots/aws-ec2.png
```

---

## Amazon RDS

```
screenshots/aws-rds.png
```

---

## Website

```
screenshots/webpage.png
```

---

## Terraform Output

```
screenshots/terraform-output.png
```

---

## S3 Backend

```
screenshots/aws-s3-backend.png
```

---

# Technologies Used

- Terraform
- AWS
- Amazon VPC
- Amazon EC2
- Amazon RDS MySQL
- Amazon S3
- Amazon Linux 2023
- Nginx
- AWS CLI

---

# Key Terraform Concepts Demonstrated

This project demonstrates:

- Infrastructure as Code (IaC)
- Modular Terraform Design
- Remote State Management
- Multi-AZ Networking
- Public and Private Subnets
- NAT Gateway
- Security Groups
- EC2 Provisioning
- Amazon RDS Deployment
- Variables and Outputs
- Resource Tagging
- Least-Privilege Security

---

# Lessons Learned

This project strengthened my understanding of:

- Designing secure AWS network architectures
- Creating reusable Terraform modules
- Connecting modules using variables and outputs
- Building multi-tier cloud infrastructure
- Deploying private databases securely
- Applying least-privilege access controls
- Managing Terraform state remotely using Amazon S3

---

# Cleanup

To remove all provisioned resources:

```bash
terraform destroy
```

---

# Author

**Anna Idongesit Ozor**

HUG Lagos/Ibadan Terraform Challenge – Week 3

GitHub: https://github.com/AnnaOzor

LinkedIn: https://www.linkedin.com/in/annaozor