# Module 11 Recommendation — Versioned Negotiation Engine

**Source module:** [11 Commercial Decisions & Negotiation Management](../modules/11-commercial-decisions-and-negotiation-management.md)

## Recommendation

Model each offer and counteroffer as an immutable version with structured terms, approvals, expiry, comparison, and acceptance controls.

## Implementation Priorities

1. Create a canonical commercial-terms schema.
2. Support approval thresholds and delegated authority.
3. Preserve negotiation evidence and communications.
4. Use AI for comparison and risk prompts, not autonomous acceptance.

## Governance and Controls

- Assign an accountable capability owner and technical owner.
- Record material design choices as Architecture Decision Records.
- Define measurable service levels, risks, dependencies, and adoption metrics.
- Validate tenant isolation, security, auditability, data ownership, and regulatory obligations.
- Review the recommendation during roadmap planning and before production readiness approval.

## Expected Outcome

Accepted terms match the approved version used to create the deal or contract.

## Suggested Evidence

- Approved architecture or product decision record
- Implementation backlog and dependency map
- Security, data, and operational readiness review
- Automated test and monitoring evidence
- Runbook and ownership entry in the service catalog

---

**Normative specification:** [Module 11](../modules/11-commercial-decisions-and-negotiation-management.md)
