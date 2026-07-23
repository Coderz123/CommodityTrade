# Module 20 Recommendation — Analytics Lakehouse

**Source module:** [20 Reporting, Analytics & Business Intelligence](../modules/20-reporting-analytics-and-business-intelligence.md)

## Recommendation

Adopt an analytics lakehouse fed by the operational event stream, supported by an operational data store and governed semantic metrics layer.

## Implementation Priorities

1. Separate operational workloads from analytical queries.
2. Create conformed dimensions and canonical KPIs.
3. Preserve lineage from dashboards and AI insights to source events.
4. Implement row-level tenant and organization security.

## Governance and Controls

- Assign an accountable capability owner and technical owner.
- Record material design choices as Architecture Decision Records.
- Define measurable service levels, risks, dependencies, and adoption metrics.
- Validate tenant isolation, security, auditability, data ownership, and regulatory obligations.
- Review the recommendation during roadmap planning and before production readiness approval.

## Expected Outcome

Published KPIs are reproducible, governed, timely, and consistent across dashboards.

## Suggested Evidence

- Approved architecture or product decision record
- Implementation backlog and dependency map
- Security, data, and operational readiness review
- Automated test and monitoring evidence
- Runbook and ownership entry in the service catalog

---

**Normative specification:** [Module 20](../modules/20-reporting-analytics-and-business-intelligence.md)
