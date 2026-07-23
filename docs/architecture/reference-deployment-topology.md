                        Internet
                            │
                    Global DNS / CDN
                            │
                  Web Application Firewall
                            │
                    API Gateway / Ingress
                            │
                Load Balancer / Service Mesh
                            │
      ┌────────────────────────────────────────────┐
      │          Kubernetes Cluster                │
      │                                            │
      │  Identity Service                          │
      │  Marketplace Service                       │
      │  Deal Service                              │
      │  Contract Service                          │
      │  Logistics Service                         │
      │  Payment Service                           │
      │  Quality Service                           │
      │  Compliance Service                        │
      │  Case Service                              │
      │  Workflow Service                          │
      │  AI Service                                │
      │  Search Service                            │
      │  Integration Service                       │
      │  Reporting Service                         │
      └────────────────────────────────────────────┘
                  │             │             │
         Message Broker     Object Storage   Databases
                  │             │             │
           Analytics Lakehouse  Event Store  Audit Store
