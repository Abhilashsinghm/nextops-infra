# NextOps Infrastructure Automation using Terraform & Azure DevOps

## Overview

This repository contains the Infrastructure as Code (IaC) implementation for the NextOps application deployment on Microsoft Azure.

The infrastructure is provisioned using Terraform with a modular architecture and deployed through Azure DevOps CI/CD pipelines. The solution includes networking, security, Key Vault integration, virtual machines, and reusable Terraform modules.

## Deployment Architecture

```text
Azure DevOps
     │
     ▼
Terraform Pipeline
     │
     ▼
Resource Group
     │
     ├── Virtual Network
     │      ├── FE Subnet
     │      ├── BE Subnet
     │      └── DB Subnet
     │
     ├── Key Vault
     │      └── VM Password Secret
     │
     ├── FE VM
     └── BE VM
```



## Architecture Components

The deployment provisions the following Azure resources:

- Resource Groups
- Virtual Network (VNet)
- Frontend, Backend and Database Subnets
- Network Security Groups (NSG)
- Public IP Addresses
- Azure Key Vault
- Linux Virtual Machines
- Network Interfaces (NICs)

## Repository Structure

```text
nextops-infra/
│
├── azure-pipelines.yml
├── modules/
│   ├── azure_keyvault/
│   ├── azurerm_Linux_virtual_machine/
│   ├── azurerm_nsg/
│   ├── azurerm_public_ip/
│   ├── azurerm_resource_group/
│   ├── azurerm_subnet/
│   └── azurerm_virtual_network/
│
└── env/
    └── dev/
        ├── main.tf
        ├── provider.tf
        ├── variable.tf
        └── terraform.tfvars
```

## Prerequisites

Before running the deployment, ensure the following prerequisites are available:

- Azure Subscription
- Azure CLI
- Terraform
- Azure DevOps Project
- Azure DevOps Service Connection
- Remote Terraform Backend Storage Account

## Remote State Configuration

Create the following resources manually before executing Terraform:

```text
Resource Group  : storage-account-rg
Storage Account : locker30091994
Container       : tfstate
```

These resources are used to maintain the remote Terraform state file.

## Key Vault Preparation

Before running the Azure DevOps pipeline:

### Step 1: Create Key Vault

```bash
terraform apply -target="module.keyvault"
```

### Step 2: Create Secret

Create the VM administrator password secret manually.

```bash
az keyvault secret set \
  --vault-name kv-dev-nextops001 \
  --name vm-admin-password \
  --value "<password>"
```

### Step 3: Assign Permissions

#### User Permissions

- Owner / Contributor on Subscription
- Key Vault Administrator on Key Vault

#### Azure DevOps Service Connection Permissions

- Contributor on Subscription
- Key Vault Secrets User on Key Vault

> Note: Key Vault Reader role is not sufficient because Terraform needs permission to read secret values.

## Deployment Workflow

### Initialize Terraform

```bash
terraform init
```

### Validate Configuration

```bash
terraform validate
```

### Generate Execution Plan

```bash
terraform plan
```

### Deploy Infrastructure

```bash
terraform apply
```

Alternatively, infrastructure can be deployed through the Azure DevOps pipeline.

## Azure DevOps Pipeline Stages

1. Terraform Init
2. Terraform Validate
3. Terraform Plan
4. Terraform Apply

## Security Implementation

- Secrets stored in Azure Key Vault
- No hardcoded passwords
- RBAC-based access control
- Separate NSGs for Frontend and Backend tiers
- Controlled inbound access through security rules

## Author

**Abhilash Singh**

Senior DevOps Engineer | Azure Cloud | Terraform | CI/CD | DevSecOps
