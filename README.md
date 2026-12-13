# Enterprise Cloud Platform / Landing Zone

A production-oriented Azure landing zone built with Terraform, Microsoft Entra ID, Azure Policy, hub-and-spoke networking, private connectivity, centralized monitoring, and GitHub Actions OIDC automation.

## Project Overview

This project implements a governed Azure cloud foundation for Dev, Test, and Production workloads.

It demonstrates:

- Enterprise identity and access management
- Azure RBAC and least-privilege access
- Governance through Azure Policy and resource tagging
- Hub-and-spoke virtual networking
- Private DNS and private connectivity foundations
- Azure Key Vault security foundations
- Centralized monitoring with Log Analytics
- Terraform Infrastructure as Code
- Remote Terraform state stored in Azure Storage
- GitHub Actions CI/CD using workload identity federation
- Controlled Terraform plan and apply workflows

## Architecture

The platform was designed and deployed with the following components:

- A shared hub virtual network
- Dedicated Dev, Test, and Production spoke virtual networks
- VNet peering between the hub and spokes
- Network security groups
- Azure Key Vault
- Private DNS zones
- Centralized Log Analytics workspace
- Azure Storage for Terraform remote state
- Microsoft Entra ID application registration for GitHub Actions
- Azure RBAC assignments for platform automation
- Azure Policy assignments for governance and tagging

The Azure environment was successfully validated and then destroyed after completion to avoid ongoing cloud charges. The repository preserves the implementation, Terraform modules, deployment workflows, and validation history.

### Resource Groups

| Resource group | Purpose |
|---|---|
| `rg-enterprise-landing-zone-networking` | Hub-and-spoke networking resources |
| `rg-enterprise-landing-zone-security` | Key Vault and security resources |
| `rg-enterprise-landing-zone-monitoring` | Log Analytics and monitoring resources |
| `rg-enterprise-landing-zone-tfstate` | Terraform remote state storage |

### Virtual Networks

| Virtual network | Role |
|---|---|
| `vnet-enterprise-hub` | Shared connectivity and platform services |
| `vnet-enterprise-dev` | Development workloads |
| `vnet-enterprise-test` | Test workloads |
| `vnet-enterprise-prod` | Production workloads |

## Implemented Project Phases

1. Project foundation and architecture
2. Identity and access management
3. Governance and compliance
4. Hub-and-spoke networking
5. Private connectivity and platform security
6. Centralized logging and monitoring
7. Terraform platform automation
8. CI/CD deployment workflow
9. Testing, validation, documentation, and cleanup

## Terraform Structure

```text
enterprise-cloud-landing-zone/
├── .github/
│   └── workflows/
│       ├── terraform-check.yml
│       └── terraform-deploy.yml
├── architecture/
├── docs/
├── scripts/
│   └── terraform-check.sh
├── terraform/
│   ├── backend.tf
│   ├── main.tf
│   ├── outputs.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── versions.tf
│   └── modules/
│       ├── governance/
│       ├── identity/
│       ├── monitoring/
│       ├── networking/
│       └── security/
├── .gitignore
└── README.md