# 🌐 Project 3: Custom VPC Architecture with Secure Remote State Locking

This project documents the architectural implementation of a secure, production-grade **Custom AWS Virtual Private Cloud (VPC)** designed completely from scratch using Terraform. It moves away from the constraints of default network scopes to construct an isolated, multi-tiered cloud data center footprint.

Additionally, this project implements a highly secure **Remote S3 Backend Engine with Stateful Concurency Locking via DynamoDB**, ensuring corporate collaboration safeguards are fully established.

---

## 🗺️ Network Topology & Architecture Blueprint

```text
[ Public Internet ]
       │
[ Internet Gateway (IGW) ] <─── Stateful Ingress Rules (Web Security Group)
       │
┌──────┴──────────────────────────────────────────────────────────────────┐
│ CUSTOM VPC BOUNDARY (10.0.0.0/16)                                       │
│                                                                         │
│  ⚙️ Public Network Zone (Route Table: 0.0.0.0/0 -> IGW)                   │
│  ├── public-subnet-1 (10.0.1.0/24)                                      │
│  │   ├── 🖥️ EC2 Web Server (Nginx Automated Boot)                      │
│  │   └── 🛡️ NAT Gateway Device (Elastic IP Allocated)                  │
│  └── public-subnet-2 (10.0.2.0/24)                                      │
│                                                                         │
│  🔒 Private Network Zone (Route Table: 0.0.0.0/0 -> NAT GW)             │
│  ├── private-subnet-1 (10.0.101.0/24) ──► [Safe Outbound Update Path]   │
│  └── private-subnet-2 (10.0.102.0/24)                                   │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## 📚 Core Concepts & Topics Mastered

### 🕸️ Networking & Custom Infrastructure Routing
*   **Custom VPC Configuration:** Building a dedicated private network segment assigning clean CIDR constraints (`10.0.0.0/16`).
*   **Subnet Segmentation:** Separating the environment into Public tiers (for customer-facing web traffic) and Private tiers (for database backends).
*   **Internet Gateway (IGW):** Opening a bi-directional transit gate to map public packet delivery paths outward to the internet.
*   **NAT Gateway & Elastic IP:** Setting up a safe, one-way outbound network valve to let isolated backend assets fetch updates securely without exposing their internal private IP fingerprints to the public web.
*   **Route Tables & Associations:** Programmatically routing internal cloud traffic via standard destination matching parameters.

### 🔐 Cryptography & Local Target Delivery
*   **Programmatic Key Generation (`tls_private_key`):** Generating local 4096-bit RSA cryptographic private/public key arrays natively inside the workspace.
*   **Automated AWS Key Registration (`aws_key_pair`):** Uploading generated keys onto active cloud console authorization panels instantly.
*   **Sensitive Content Storage (`local_sensitive_file`):** Exporting private `.pem` key payload items safely onto local terminal drives while restricting local file permissions to `0600`.

### 💾 High-Availability Remote State Management
*   **Remote Storage Backend (`backend "s3"`):** Migrating local state tracking caches (`terraform.tfstate`) safely up into a persistent, encrypted cloud-managed S3 bucket array.
*   **State Locking Table (`aws_dynamodb_table`):** Configuring a custom partition index string key (`LockID`) inside DynamoDB to block multi-user compilation overlaps and guard against concurrency tracking collisions.

---

## 📁 Project File Layout

```text
03-custom-vpc/
├── modules/
│   └── network/
│       ├── main.tf            # Core cloud resource building declarations
│       ├── variables.tf       # Parameter placeholders defining child properties
│       └── outputs.tf         # Exposing internal metrics upward to root layers
├── outputs.tf                 # Global parent console display structures
├── providers.tf               # Cloud provider API configurations (Region: ap-south-1)
├── terraform.tfvars           # Dynamic local value definitions
├── variables.tf               # Global root workspace parameter definitions
└── README.md                  # System operation blueprint documentation
```

---

## 🛠️ Step-by-Step Deployment Pipeline

Follow these structural steps to initialize and deploy this workspace:

### 1. Provision Storage Prerequisites
Before moving state maps to the cloud, create your backend storage resources locally or via the AWS Console:
*   An S3 Bucket with **Bucket Versioning Enabled**.
*   A DynamoDB Table with the Partition Key set to exactly **`LockID` (String)**.

### 2. Run the Deployment Sequence
```bash
# Initialize the workspace and pull down required network and utility drivers
terraform init

# Review the cloud asset structural modifications
terraform plan

# Apply changes to deploy your isolated VPC and automated Nginx instance
terraform apply --auto-approve
```

### 3. Verify System Operations
Once the deployment wraps up successfully, use these inspection commands:
```bash
# Print your clean environment outputs (VPC IDs, instance IPs, S3 buckets) directly on your screen
terraform output

# Check your directory to see the securely generated .pem file
ls -la *.pem
```
