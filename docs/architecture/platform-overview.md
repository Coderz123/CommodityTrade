# Platform Architecture Overview

```mermaid
flowchart TB
  UX[Web and Partner Channels] --> EDGE[CDN / WAF / API Gateway]
  EDGE --> BIZ[Business Domain Services]
  BIZ --> SHARED[Shared Platform Services]
  BIZ <--> BUS[Event Bus and Messaging]
  SHARED <--> BUS
  BUS --> DATA[Operational Stores / Event Store / Search]
  BUS --> LAKE[Analytics Lakehouse and AI]
  INT[External Partners and Enterprise Systems] <--> EDGE
  INT <--> BUS
  SEC[Security Control Plane] -. governs .-> EDGE
  SEC -. governs .-> BIZ
  SEC -. governs .-> DATA
  OPS[Platform Engineering and Reliability] -. operates .-> EDGE
  OPS -. operates .-> BIZ
  OPS -. operates .-> DATA
```
