# 🌐 Terraform + Ansible EC2 Web Server Project 🚀

![Terraform](https://img.shields.io/badge/Terraform-1.14.3-blue)
![Ansible](https://img.shields.io/badge/Ansible-Playbook-red)
![AWS](https://img.shields.io/badge/AWS-EC2-orange)
![License](https://img.shields.io/badge/License-MIT-green)

---

## ✨ Project Description

This project automates the deployment of a **beautiful “Hello World” web page** on AWS EC2 using **Terraform** and **Ansible**.  

- **Terraform** provisions the cloud infrastructure: VPC, subnet, security group, internet gateway, and EC2 instance.  
- **Ansible** configures the EC2 instance and deploys a **dynamic, modern landing page**.  
- The page shows the EC2 hostname and is styled with gradients, shadows, and centered content.  

This project demonstrates **Infrastructure as Code**, **modular design**, and **automation** in action. Perfect for DevOps learners and cloud enthusiasts.  

---

## 🌄 Demo Preview

Here’s a screenshot of the deployed web page:

![Web Page Preview](images/demo-preview.png)

> Tip: Replace this image with an actual screenshot of your deployed page.

---

## 🏗️ Architecture Overview

![Terraform + Ansible Architecture](images/architecture-diagram.png)

- **VPC & Subnet:** Network isolation  
- **EC2 Instance:** Hosts the web server  
- **Security Group:** SSH & HTTP/HTTPS access  
- **Ansible Playbook:** Installs Apache and deploys the styled HTML page  

---

## ⚡ Prerequisites

- **AWS Account** with credentials configured (`~/.aws/credentials`)  
- **Terraform v1.14+** installed  
- **Ansible v2.10+** installed  
- SSH Key pair for EC2 access (e.g., `~/.ssh/myec2_key`)  

---

