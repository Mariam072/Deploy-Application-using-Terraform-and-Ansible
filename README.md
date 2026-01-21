# Deploy-Application-using-Terraform-and-Ansible
This project demonstrates a fully automated deployment of a web server on AWS EC2 using Terraform and Ansible. It leverages Terraform to provision the necessary cloud infrastructure—including VPC, subnet, security group, internet gateway, and EC2 instances—while Ansible is used to configure the EC2 instance and deploy a visually appealing 

Terraform + Ansible EC2 Web Server Project






🌐 Terraform + Ansible EC2 Web Server Project 🚀








✨ Project Description

Deploy a stunning web page automatically on AWS using Terraform and Ansible!

Terraform provisions the cloud infrastructure (VPC, subnet, EC2, security groups)

Ansible configures the EC2 instance and deploys a dynamic “Hello World” page

Modern, gradient-styled landing page with hostname displayed for each instance

This project is perfect for DevOps enthusiasts and cloud learners who want to see infrastructure as code + automation in action.

🌄 Demo Preview

Here’s what the web page looks like when deployed:

Tip: Replace this image with a real screenshot from your EC2 deployment. You can take a snapshot of your browser showing the page and save it as demo-preview.png in the repo.

📦 Architecture Overview

VPC & Subnet for network isolation

EC2 Instance for hosting the web server

Security Groups to allow SSH & HTTP access

Ansible Playbook deploys Apache and the styled HTML page

Architecture
Terraform Module Structure:

root/
│
├── module_subnet/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── module_ec2/
│   ├── ec2.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── ansible/
│   └── playbook.yml
│
├── root.tf
├── locals.tf
├── variables.tf
└── outputs.tf

Resources Provisioned

VPC (imported manually or created via Terraform)

Public Subnet

Internet Gateway & Route Table

Security Group (dynamic ports for SSH, HTTP, HTTPS)

EC2 Instance (Amazon Linux 2)

Ansible Provisioning for Apache web server and HTML page

Features

Dynamic security group ports based on environment (prod or non-prod)

Public IP association for EC2 to access from the internet

Automatic deployment of a beautiful, styled “Hello World” web page

Optional: automatic re-run of Ansible playbook when updated

Terraform modules for reusability and separation of concerns

Prerequisites

AWS Account with credentials configured (~/.aws/credentials)

Terraform v1.14+ installed

Ansible v2.10+ installed

SSH Key pair for EC2 access (example: ~/.ssh/myec2_key)

Setup & Deployment
1. Clone the repository
git clone <your-repo-url>
cd project_day3

2. Initialize Terraform
terraform init

3. Apply Terraform
terraform apply


This provisions EC2, Subnet, Security Group, and Internet Gateway.

Also triggers Ansible via null_resource to configure Apache and deploy the page.

4. Access the Web Page

Get the public IP of the EC2 instance:

terraform output ec2_public_ips


Open in a browser:

http://<PUBLIC_IP>/


You should see a beautiful page like:

Hello World 🚀
From Terraform + Ansible on <EC2 hostname>
Welcome to your amazing cloud journey!
