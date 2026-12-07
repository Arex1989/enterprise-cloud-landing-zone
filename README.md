# Enterprise Cloud Platform / Landing Zone

A production-oriented Azure landing zone designed to provide secure, governed, scalable, and automated cloud foundations for enterprise workloads.

## Project Overview

This project implements an enterprise cloud platform using Microsoft Azure and Terraform. It establishes the foundational architecture required to deploy and manage Dev, Test, and Production workloads consistently.

The platform focuses on:

- Enterprise identity and access management
- Cloud governance and compliance
- Hub-and-spoke networking
- Private connectivity and security
- Centralised monitoring and logging
- Infrastructure as Code
- CI/CD-based platform automation

## Objectives

- Design a secure and scalable Azure landing-zone architecture
- Apply least-privilege access using Microsoft Entra ID and Azure RBAC
- Enforce governance through Azure Policy and resource tagging
- Separate Dev, Test, and Production environments
- Build reusable Terraform modules
- Implement secure and repeatable deployment workflows
- Provide centralised monitoring and compliance visibility

## Planned Architecture

The platform will include:

- Microsoft Entra ID
- Azure management groups and subscriptions
- Hub-and-spoke virtual networking
- Azure Firewall
- Network Security Groups
- Private Endpoints and Private DNS
- Azure Key Vault
- Azure Storage
- Log Analytics and Azure Monitor
- Microsoft Defender for Cloud
- Terraform
- GitHub Actions

## Project Phases

1. Project foundation and architecture
2. Identity and access management
3. Governance and compliance
4. Hub-and-spoke networking
5. Private connectivity and platform security
6. Centralised logging and monitoring
7. Terraform platform automation
8. CI/CD and deployment workflow
9. Testing, validation and documentation

## Repository Structure

```text
enterprise-cloud-landing-zone/
├── architecture/
├── docs/
├── terraform/
│   ├── environments/
│   │   ├── dev/
│   │   ├── test/
│   │   └── prod/
│   └── modules/
├── .github/
│   └── workflows/
└── README.md