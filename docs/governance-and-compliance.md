# Governance and Compliance

## Purpose

This document defines the governance and compliance controls for the Enterprise Cloud Platform / Landing Zone.

The goal is to ensure that Azure resources are deployed consistently, securely and in accordance with defined organisational standards.

## Governance Principles

- Policy-driven governance
- Secure-by-default configuration
- Consistent resource tagging
- Approved-region deployment
- Centralised monitoring
- Environment separation
- Auditable changes
- Least-privilege access
- Infrastructure as Code

## Required Resource Tags

The following tags are required on supported Azure resources:

| Tag | Purpose |
|---|---|
| `Environment` | Identifies Dev, Test or Production |
| `Application` | Identifies the application or workload |
| `BusinessUnit` | Identifies the responsible business unit |
| `Owner` | Identifies the technical or business owner |
| `CostCenter` | Supports cost allocation and reporting |
| `DataClassification` | Identifies the sensitivity of the data |
| `ManagedBy` | Identifies the management method, such as Terraform |

Resources that do not contain the required tags should be denied or remediated according to the policy mode.

## Approved Azure Locations

The initial approved Azure regions are:

- Germany West Central
- West Europe
- North Europe

The approved-region policy prevents resources from being deployed to unapproved locations.

Global resources are excluded where Azure requires the location value `global`.

## Policy Definitions

The Terraform governance module creates the following custom policies:

### Required Tag Policies

A separate policy definition is created for each mandatory tag. The policy checks whether the tag exists and denies deployment when it is missing.

### Allowed Locations Policy

The allowed-locations policy restricts resources to the approved Azure regions defined in Terraform variables.

## Policy Enforcement Model

The project uses the following enforcement approach:

| Control | Enforcement |
|---|---|
| Required tags | Deny non-compliant resources |
| Approved regions | Deny unapproved regions |
| Public exposure | Audit initially, then deny where appropriate |
| Diagnostic logging | Audit initially, then deploy or deny |
| Storage security | Deny insecure configurations |
| Resource types | Restrict unapproved services |

Policies should initially be tested in a non-production environment before being applied broadly.

## Management Scope

Policies may be assigned at the following scopes:

1. Management group
2. Subscription
3. Resource group

Management-group assignments provide the broadest level of consistency. Subscription or resource-group assignments can be used where different environments require different controls.

## Compliance Monitoring

Compliance will be monitored through:

- Azure Policy compliance results
- Azure Activity Logs
- Azure Resource Graph
- Azure Monitor
- Microsoft Defender for Cloud
- Periodic governance reviews

## Exception Process

Exceptions must be:

- Documented
- Approved by the responsible platform or security owner
- Limited to a defined scope
- Time-bound
- Reviewed regularly
- Removed when no longer required

## Terraform Implementation

The governance module is located at:

```text
terraform/modules/governance/
├── main.tf
├── variables.tf
└── outputs.tf