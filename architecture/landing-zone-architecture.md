# Enterprise Landing Zone Architecture

## 1. Architecture Overview

This landing zone provides a secure and governed foundation for deploying enterprise workloads on Microsoft Azure.

The architecture separates platform services from application workloads and provides dedicated environments for Development, Testing, and Production.

The design follows:

- Zero Trust principles
- Least-privilege access
- Defence in depth
- Centralised governance
- Private-by-default connectivity
- Infrastructure as Code
- Environment isolation

## 2. Logical Architecture

```text
Microsoft Entra ID
        |
Management Group Hierarchy
        |
Platform Subscription
        |
     Hub VNet
   /     |      \
Firewall DNS  Monitoring
   |
VNet Peering
   |
------------------------------------------------
|                  |                           |
Dev Spoke       Test Spoke                Prod Spoke
|                  |                           |
Dev workloads   Test workloads          Production workloads