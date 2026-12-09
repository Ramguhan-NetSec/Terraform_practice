# Terraform AWS EC2 & Nginx Automated Deployment

This repository contains a Terraform Infrastructure-as-Code (IaC) project that provisions an **AWS EC2 instance**, configures a **Security Group** for SSH and HTTP access, uploads an **SSH Key Pair**, and automatically installs and starts **Nginx** using Terraform provisioners (`file` and `remote-exec`).

---

## Architecture & Resources Created

* **AWS Key Pair (`aws_key_pair`):** Registers your local public SSH key (`levelup_key.pub`) in AWS for secure passwordless access.
* **AWS Security Group (`aws_security_group`):** Configures inbound firewall rules allowing **SSH (TCP 22)** for provisioning/administration and **HTTP (TCP 80)** for web traffic, plus unrestricted outbound internet access.
* **AWS EC2 Instance (`aws_instance`):** Launches a `t3.micro` instance using region-specific AMI mapping (`lookup(var.AMIS, var.AWS_REGION)`).
* **Software Provisioning (`file` & `remote-exec`):** Copies `installNginx.sh` onto the newly booted instance and executes it over SSH to install and start the Nginx web server.

---

## Project Structure

```text
Terraform installing software/
├── provider.tf          # AWS provider configuration and region settings
├── variable.tf          # Input variable declarations (region, AMIs, SSH key paths, username)
├── resources.tf         # Key pair, security group, EC2 instance, and provisioners
├── installNginx.sh      # Bash script to wait for cloud-init and install/start Nginx
├── terraform.tfvars     # (Ignored by Git) Local sensitive values and overrides
└── .terraform.lock.hcl  # Provider dependency lock file
```

---

## Prerequisites

1. **Terraform CLI** installed (`terraform -v`)
2. **AWS Account & IAM User** with programmatic access configured locally (`aws configure` or `terraform.tfvars`)
3. **SSH Key Pair** generated inside the project directory:
   ```bash
   ssh-keygen -t rsa -b 4096 -f ./levelup_key -N ""
   ```

---

## Quick Start

1. **Navigate to the project folder:**
   ```bash
   cd "Terraform installing software"
   ```

2. **Create a `terraform.tfvars` file** (excluded from Git via `.gitignore`) with your AWS credentials and settings:
   ```hcl
   AWS_ACCESS_KEY = "YOUR_AWS_ACCESS_KEY"
   AWS_SECRET_KEY = "YOUR_AWS_SECRET_KEY"
   AWS_REGION     = "eu-north-1"
   ```

3. **Initialize Terraform:**
   ```bash
   terraform init
   ```

4. **Preview the execution plan:**
   ```bash
   terraform plan -out=terra.out
   ```

5. **Deploy the infrastructure:**
   ```bash
   terraform apply "terra.out"
   ```

6. **Verify Deployment:**
   Copy the EC2 instance's **Public IPv4 address** from the AWS Console and open `http://<PUBLIC_IP>` in your browser to view the running Nginx welcome page.

---

## Cleanup

To avoid ongoing AWS charges after testing, destroy all created resources:

```bash
terraform destroy
```

---

## Security Best Practices Used

* **`.gitignore` Protection:** Excludes `.terraform/` provider binaries, `*.tfstate*` state files, `*.tfvars` secret files, saved plan outputs (`*.out`), and private SSH keys (`levelup_key`).
* **Key-Based SSH Authentication:** Disables password authentication in favor of asymmetric SSH key pairs.
