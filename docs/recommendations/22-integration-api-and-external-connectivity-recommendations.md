# Module 22 Recommendation — Integration Platform / iPaaS

**Source module:** [22 Integration, API & External Connectivity](../modules/22-integration-api-and-external-connectivity.md)

## Recommendation

Build a dedicated integration platform composed of an API gateway, integration gateway, event bus, webhook service, connector framework, transformation service, and developer portal.

## Implementation Priorities

1. Use canonical contracts and versioned schemas.
2. Require idempotency, retries, dead-letter handling, and observability.
3. Isolate partner credentials and connectivity.
4. Provide sandbox, documentation, SDKs, and onboarding controls.

## Governance and Controls

- Assign an accountable capability owner and technical owner.
- Record material design choices as Architecture Decision Records.
- Define measurable service levels, risks, dependencies, and adoption metrics.
- Validate tenant isolation, security, auditability, data ownership, and regulatory obligations.
- Review the recommendation during roadmap planning and before production readiness approval.

## Expected Outcome

External systems can integrate without direct access to internal service databases.

## Suggested Evidence

- Approved architecture or product decision record
- Implementation backlog and dependency map
- Security, data, and operational readiness review
- Automated test and monitoring evidence
- Runbook and ownership entry in the service catalog

---

**Normative specification:** [Module 22](../modules/22-integration-api-and-external-connectivity.md)
