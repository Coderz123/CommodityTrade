# Architecture Guide

CommodityTrade is organized as a layered enterprise platform.

## Layers

1. **Business architecture** — marketplace, negotiation, deals, contracts, inventory, production, quality, logistics, payments, compliance, cases, and collaboration.
2. **Information architecture** — canonical entities, master and reference data, events, identifiers, lineage, retention, and governance.
3. **Application architecture** — bounded contexts, services, APIs, workflows, policies, search, AI, analytics, and integrations.
4. **Technology architecture** — cloud, Kubernetes, data stores, messaging, security, observability, deployment, backup, and recovery.
5. **Operating architecture** — governance, DevSecOps, quality engineering, team topology, service ownership, and continuous improvement.

## Shared Platform Services

- Identity and authentication
- Authorization and policy decisions
- Workflow and task management
- Documents and records
- Notifications and collaboration
- Event store and audit
- Search and analytics
- AI services
- Integration platform
- Configuration and master data

## Key Architecture Documents

- [Business Domain Model](../product/business-domain-model-source.md)
- [Enterprise Data Architecture](../modules/23-enterprise-data-architecture-and-information-model.md)
- [Microservice Architecture](../modules/24-microservice-architecture-and-service-decomposition.md)
- [Infrastructure Architecture](../modules/25-infrastructure-deployment-and-cloud-architecture.md)
- [Security Architecture](../modules/26-security-architecture-and-zero-trust-framework.md)
- [Non-Functional Requirements](../modules/27-non-functional-requirements-and-quality-attributes.md)
- [Governance and Operating Model](../modules/28-enterprise-governance-delivery-and-operating-model.md)
