# Module 10 Recommendation — Transaction Control Tower

**Source module:** [10 Deal Workspace & Transaction Management](../modules/10-deal-workspace-and-transaction-management.md)

## Recommendation

Position the Deal Workspace as the cross-domain control tower using projections and links rather than owning every downstream record.

## Implementation Priorities

1. Maintain a deal aggregate for commercial identity and status.
2. Build timeline and summary read models from domain events.
3. Expose risks, tasks, documents, payments, quality, and logistics in one workspace.
4. Avoid direct writes into owned downstream services.

## Governance and Controls

- Assign an accountable capability owner and technical owner.
- Record material design choices as Architecture Decision Records.
- Define measurable service levels, risks, dependencies, and adoption metrics.
- Validate tenant isolation, security, auditability, data ownership, and regulatory obligations.
- Review the recommendation during roadmap planning and before production readiness approval.

## Expected Outcome

A user can reconstruct deal status and history from one governed workspace.

## Suggested Evidence

- Approved architecture or product decision record
- Implementation backlog and dependency map
- Security, data, and operational readiness review
- Automated test and monitoring evidence
- Runbook and ownership entry in the service catalog

---

**Normative specification:** [Module 10](../modules/10-deal-workspace-and-transaction-management.md)
