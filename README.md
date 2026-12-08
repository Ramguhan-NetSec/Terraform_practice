# Terraform Practice Repository

A collection of hands-on **Terraform (Infrastructure as Code)** labs and projects focused on automating cloud infrastructure on **AWS**.

---

## Projects & Labs

| Folder | Description | Key AWS & Terraform Concepts |
| :--- | :--- | :--- |
| **[Terraform installing software](./Terraform%20installing%20software)** | Provisions an AWS EC2 instance, configures a Security Group, and automatically installs & starts **Nginx**. | `aws_instance`, `aws_security_group`, `aws_key_pair`, `map` & `lookup()`, `file` & `remote-exec` provisioners |

---

## Core Terraform Workflow Used

```bash
terraform init                  # Initialize working directory & download provider plugins
terraform plan -out=terra.out   # Preview and save the execution plan
terraform apply "terra.out"     # Apply the saved execution plan
terraform destroy               # Tear down infrastructure to avoid cloud charges
```

---

## Repository Security Practices

* **No Secrets Committed:** `.tfvars`, `.tfstate*`, saved `.out` plans, `.terraform/` binaries, and private SSH keys are excluded via the root `.gitignore`.
