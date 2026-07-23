# Commodity Trade Lifecycle

```mermaid
flowchart LR
  M[Marketplace] --> N[Negotiation]
  N --> D[Deal]
  D --> C[Contract]
  C --> I[Inventory / Production]
  I --> Q[Quality]
  Q --> L[Logistics]
  L --> P[Payments / Settlement]
  P --> X[Closeout / Reporting]
  CMP[Compliance and Risk] -. controls .-> M
  CMP -. controls .-> D
  CMP -. controls .-> C
  CMP -. controls .-> L
  CASE[Cases, Claims and Disputes] -. manages exceptions .-> D
  CASE -. manages exceptions .-> L
  CASE -. manages exceptions .-> P
```
