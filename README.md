# NextOps Azure Infrastructure Automation (Terraform + DevSecOps CI/CD)

[![Terraform DevSecOps CI](https://github.com/Abhilashsinghm/nextops-infra/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/Abhilashsinghm/nextops-infra/actions/workflows/terraform-ci.yml)

Production-oriented, modular **Terraform** Infrastructure as Code (IaC) for provisioning a segmented, least-privilege **Microsoft Azure** workload environment with **Azure DevOps** and **GitHub Actions** DevSecOps pipelines.

---

## Architecture Overview

```text
GitHub Actions / Azure DevOps
  ├── Security & Lint Gates (parallel): tfsec / Trivy + TFLint + Gitleaks
  ├── Terraform fmt -check + validate + plan (-out=tfplan)
  ├── Manual Approval Gate (main branch)
  └── Terraform apply (reviewed tfplan artifact)
         │
         ▼
Azure Resource Group (rg-dev-nextops)
  ├── Virtual Network (10.0.0.0/16)
  │     ├── FE-subnet (10.0.1.0/24) ── FE-NSG (443 from Internet, 22 from Bastion only) ── FE-VM
  │     ├── BE-subnet (10.0.2.0/24) ── BE-NSG (8000 from FE-subnet, 22 from Bastion only) ── BE-VM (No Public IP)
  │     ├── DB-subnet (10.0.3.0/24) ── Reserved private data tier
  │     └── AzureBastionSubnet (10.0.4.0/26)
  └── Azure Key Vault (RBAC enabled, Purge Protection enabled, Network ACL Deny)
```

---

## Key Engineering & Security Practices

- **Zero Internet-Exposed SSH:** Port `22` is restricted solely to `AzureBastionSubnet` (`10.0.4.0/26`).
- **Private Backend Tier:** `BE-VM` is provisioned with no Public IP and accepts traffic exclusively from `FE-subnet`.
- **Key Vault Hardening:** RBAC authorization, 90-day soft delete retention, purge protection, and default-deny network ACLs.
- **Strictly Typed Reusable Modules:** Every module enforces `required_version`, `required_providers`, typed `variable.tf` contracts with `validation` blocks, and explicit `output.tf` exports.
- **Immutable Plan-to-Apply Pipeline:** `azure-pipelines.yml` publishes the exact `tfplan` artifact after security scans and applies that reviewed artifact post-approval.
- **Architecture Decision Record:** See [ADR-001](docs/ADR-001-zero-trust-networking.md).

---

## Repository Structure

```text
nextops-infra/
├── .github/workflows/
│   └── terraform-ci.yml               # GitHub Actions: fmt, validate, tflint, Trivy, Gitleaks
├── azure-pipelines.yml                # Multi-stage Azure DevOps CI/CD with approval gate
├── docs/
│   └── ADR-001-zero-trust-networking.md
├── env/dev/
│   ├── backend.hcl.example            # Partial AzureRM remote state configuration
│   ├── main.tf
│   ├── provider.tf
│   ├── terraform.tfvars
│   └── variable.tf
└── modules/
    ├── azurerm_key_vault/
    ├── azurerm_linux_virtual_machine/
    ├── azurerm_nsg/
    ├── azurerm_public_ip/
    ├── azurerm_resource_group/
    ├── azurerm_subnet/
    └── azurerm_virtual_network/
```

---

## Local Usage

```bash
cd env/dev

# Initialize with partial remote backend configuration
cp backend.hcl.example backend.hcl
terraform init -backend-config=backend.hcl

# Format, validate, and preview changes
terraform fmt -check -recursive
terraform validate
terraform plan -var="admin_ssh_public_key=$(cat ~/.ssh/id_ed25519.pub)"
```

---

## Author

**Abhilash Singh** — Senior Azure Cloud & DevSecOps Engineer
