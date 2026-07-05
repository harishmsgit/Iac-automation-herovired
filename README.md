# Terraform Nginx EC2 Deployment

## Overview
This project provisions an Ubuntu EC2 instance on AWS using Terraform, installs Nginx with user data, and replaces the default landing page with a custom HTML page.

It is designed to demonstrate Infrastructure as Code (IaC) practices in a simple, repeatable, and presentation-ready way.

### What this deployment includes
- One Ubuntu 20.04 EC2 instance
- One security group allowing inbound HTTP on port 80 and SSH on port 22
- A custom Nginx welcome page
- Terraform outputs for the instance ID and public IP
- Clean teardown support through terraform destroy

---

## Architecture at a Glance

```mermaid
flowchart LR
    User[User / Browser] -->|HTTP 80| SG[Security Group]
    SG --> EC2[EC2 Instance]
    EC2 --> NGINX[Nginx Web Server]
    EC2 -->|User Data| Setup[Install Nginx + Custom HTML]
```

### Deployment flow
1. Terraform selects the Ubuntu AMI.
2. Terraform uses the default VPC and a default subnet automatically.
3. Terraform creates a security group for ports 80 and 22.
4. Terraform launches the EC2 instance and runs the startup script.
5. Terraform outputs the public IP for validation.

---

## Project Files

| File | Purpose |
| --- | --- |
| [main.tf](main.tf) | Main Terraform configuration for AWS provider, data sources, security group, EC2 instance, and user data |
| [variables.tf](variables.tf) | Input values such as region, instance type, AMI settings, and naming |
| [outputs.tf](outputs.tf) | Outputs returned after deployment, including public IP and instance ID |
| [README.md](README.md) | Documentation and run instructions |
| [.gitignore](.gitignore) | Excludes Terraform state files and local artifacts |

---

## Terraform Configuration Summary

### 1. Provider and region
- Terraform uses the AWS provider.
- The deployment targets the region defined by aws_region.
- The current AWS account ID is also captured for tagging and traceability.

### 2. AMI selection
- Terraform looks up the latest Ubuntu 20.04 AMI from Canonical.
- This ensures the instance runs a supported Ubuntu image.

### 3. Network setup
- Terraform uses the default VPC automatically.
- It also selects a default subnet automatically unless a custom subnet is provided.
- A security group is created to allow:
  - HTTP on port 80
  - SSH on port 22

### 4. EC2 instance and web server setup
- An EC2 instance of type t3.micro is created.
- A public IP address is assigned.
- A startup script installs Nginx and replaces the default page with custom HTML.

### 5. Outputs
After apply, Terraform returns:
- instance_public_ip
- instance_id
- aws_account_id

---

## Variables

The deployment is configurable through [variables.tf](variables.tf):

| Variable | Default | Purpose |
| --- | --- | --- |
| aws_region | ap-south-1 | AWS region for deployment |
| aws_account_id | 495013583028 | AWS account ID used for tagging |
| instance_type | t3.micro | EC2 instance size |
| ami_owner | 099720109477 | Ubuntu AMI owner ID |
| ami_name_filter | ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-* | Ubuntu 20.04 AMI filter |
| subnet_id | empty | Optional custom subnet ID |
| instance_name | terraform-nginx-ubuntu | Resource naming prefix |
| key_name | empty | Optional SSH key pair for access |

---

## Deployment Steps

Run the following commands from the project folder:

```bash
terraform init
terraform plan
terraform apply
```

After the apply completes, Terraform will print the public IP. Open it in a browser:

```bash
http://<public-ip>
```

To remove all created resources:

```bash
terraform destroy
```

---

## Verified Result

The deployment was validated successfully during execution.

### Evidence collected
- Terraform init completed successfully
- Terraform plan completed successfully
- Terraform apply created the EC2 instance and security group
- The Nginx website responded successfully with the custom HTML page

### Example output
```text
instance_id = "i-029733bea88a61236"
instance_public_ip = "3.95.254.130"
```

The browser response contained:

> Welcome to the Terraform-managed Nginx Server on Ubuntu

---

## Screenshot Guide

For submission or presentation purposes, attach these screenshots:

1. AWS EC2 console showing the running instance
2. Browser view of the Nginx welcome page
3. Terraform terminal output showing instance ID and public IP

---

## Project Manager Summary

This solution demonstrates a complete Infrastructure as Code workflow for deploying a web server on AWS using Terraform. It is structured clearly, easy to maintain, and fully supports provisioning and cleanup through Terraform commands. It is suitable for assignment submission, technical review, and stakeholder presentation because it shows both automation and operational clarity.
