# 🛠️ Terraform AWS Automation Sandbox

Welcome to my Terraform practice repository! This project documents my journey learning Infrastructure as Code (IaC) by automating AWS cloud deployments. It contains step-by-step modular implementations ranging from basic single-instance servers to production-ready multi-environment infrastructure bundles.

---

## 📂 Repository Architecture

```text
terraform-aws-practice/
├── 01-ec2-automation/         # Project 1: Basic standalone server deployment
│   ├── main.tf
│   └── variables.tf
├── 02-multi-resource/         # Project 2: Multi-environment infrastructure orchestration
│   ├── modules/
│   │   └── infra/            # Shared structural child module
│   │       ├── main.tf
│   │       ├── variables.tf
│   │       └── outputs.tf
│   ├── main.tf               # Root orchestrator (Dev, Staging, Prod)
│   ├── providers.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars      # (Ignored by git) Local deployment variables
└── README.md
```

---

## 🎯 Project 1: Basic EC2 & Web Server Automation

### 📋 Overview
A foundational single-directory setup designed to learn fundamental HashiCorp Configuration Language (HCL) syntax rules. This project spins up a standalone Ubuntu server running an automated Nginx configuration inside an AWS Default VPC network context.

---

## 🚀 Project 2: Multi-Environment Infrastructure Orchestration

### 📋 Overview
An advanced architectural evolution utilizing a reusable child-module strategy. This module bundle acts as an automated package template that simultaneously spins up a standalone EC2 server, dedicated environment-linked virtual firewalls (Security Groups), and decoupled cloud object storage points (S3 Buckets) across **Dev, Staging, and Production** runtime scopes concurrently.

---

## 🛠️ Getting Started & Deployment

### Prerequisites
1. Install [Terraform CLI](https://hashicorp.com).
2. Configure your [AWS CLI Credentials](https://amazon.com) (`aws configure`).

### Deployment Steps
Navigate to either project subdirectory (`01-ec2-automation` or `02-multi-resource`) and run the following deployment pipeline:

```bash
# 1. Initialize the directory and download necessary cloud provider plugins
terraform init

# 2. Review the execution blueprint and verify planned adjustments
terraform plan

# 3. Apply the architecture configuration and deploy resources live to AWS
terraform apply --auto-approve
```

### ⚠️ Security Notice
This repository utilizes a configured `.gitignore` footprint targeting `.terraform/`, `*.tfstate`, and `*.tfvars` structures to keep local operational states and private AWS access keys secured from community tracking.