# Enterprise Cloud Landing Zone Diagram

## Logical Architecture

```mermaid
flowchart TD
    A["Microsoft Entra ID"] --> B["Azure Management Groups"]

    B --> C["Platform Subscriptions"]
    B --> D["Landing Zone Subscriptions"]

    C --> C1["Connectivity"]
    C --> C2["Identity"]
    C --> C3["Management"]

    D --> E["Development"]
    D --> F["Test"]
    D --> G["Production"]

    C1 --> H["Hub VNet"]
    H --> H1["Azure Firewall"]
    H --> H2["Azure Bastion"]
    H --> H3["Private DNS"]
    H --> H4["Shared Services"]

    H --> I["VNet Peering"]

    I --> E1["Development Spoke"]
    I --> F1["Test Spoke"]
    I --> G1["Production Spoke"]

    E1 --> E2["Application Subnets"]
    E1 --> E3["Data Subnets"]
    E1 --> E4["Private Endpoints"]

    F1 --> F2["Application Subnets"]
    F1 --> F3["Data Subnets"]
    F1 --> F4["Private Endpoints"]

    G1 --> G2["Application Subnets"]
    G1 --> G3["Data Subnets"]
    G1 --> G4["Private Endpoints"]

    C3 --> J["Log Analytics"]
    C3 --> K["Azure Monitor"]
    C3 --> L["Microsoft Defender for Cloud"]

    J --> E
    J --> F
    J --> G