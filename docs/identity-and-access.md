# Identity and Access Management

## Purpose

This document defines the identity and access model for the Enterprise Cloud Platform / Landing Zone.

Microsoft Entra ID is used as the central identity provider, while Azure RBAC controls access to Azure resources.

## Identity Principles

- Least-privilege access
- Role-based access control
- Separation of platform and application responsibilities
- No routine use of permanent privileged access
- Managed identities for Azure workloads
- Workload identities for CI/CD pipelines
- Auditable administrative activity
- Centralised identity governance

## Landing-Zone Security Groups

| Group | Responsibility |
|---|---|
| `LZ-PLATFORM_ADMINISTRATORS` | Manage shared platform services and landing-zone components |
| `LZ-NETWORK_ADMINISTRATORS` | Manage networking, routing, firewall and connectivity services |
| `LZ-SECURITY_ADMINISTRATORS` | Manage security controls, policies, Defender and compliance settings |
| `LZ-APPLICATION_DEVELOPERS` | Deploy and manage approved application workloads |
| `LZ-READONLY_AUDITORS` | Review configuration, activity and compliance status |

## Access Model

| Role | Scope | Access Level |
|---|---|---|
| Platform Administrators | Platform subscriptions | Contributor or approved custom roles |
| Network Administrators | Connectivity subscription and Hub VNet | Network Contributor |
| Security Administrators | Security and management resources | Security Administrator |
| Application Developers | Application resource groups | Contributor with restrictions |
| Read-Only Auditors | Management groups and subscriptions | Reader |

## Identity Types

### Human Identities

Human users authenticate through Microsoft Entra ID and receive access through security groups rather than individual assignments wherever possible.

### Managed Identities

Azure managed identities will be used by Azure resources to access services such as:

- Key Vault
- Storage Accounts
- Azure Monitor
- Container registries
- Other approved platform services

### Workload Identities

GitHub Actions will use workload identity federation to authenticate to Azure without storing long-lived client secrets in GitHub.

## Privileged Access

Privileged access should follow these principles:

- Use separate administrative accounts where appropriate
- Use just-in-time access for privileged roles
- Require multifactor authentication
- Review privileged role assignments regularly
- Remove inactive or unnecessary assignments
- Record administrative activity through Azure Activity Logs

## Environment Access

| Environment | Developer Access | Administrative Access |
|---|---|---|
| Development | Broader deployment permissions | Platform and network administrators |
| Test | Controlled deployment permissions | Platform and application administrators |
| Production | Restricted and approved access | Privileged platform administrators |

Production access must be approved, monitored and limited to the minimum permissions required.

## Terraform Integration

The Terraform identity module creates the core Microsoft Entra ID security groups:

```text
terraform/modules/identity/
├── main.tf
├── variables.tf
└── outputs.tf