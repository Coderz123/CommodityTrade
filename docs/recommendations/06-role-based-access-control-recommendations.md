# Module 06 Recommendation — Central Authorization Service

**Source module:** [6 Role-Based Access Control (RBAC)](../modules/06-role-based-access-control.md)

## Recommendation

Use a central policy decision and enforcement model combining RBAC, ABAC, tenant context, workflow state, and resource attributes.

## Implementation Priorities

1. Define a permission catalog and role templates.
2. Support organization-specific custom roles.
3. Enforce authorization consistently at UI, API, event, and data layers.
4. Log every privileged or denied decision requiring investigation.

## Governance and Controls

- Assign an accountable capability owner and technical owner.
- Record material design choices as Architecture Decision Records.
- Define measurable service levels, risks, dependencies, and adoption metrics.
- Validate tenant isolation, security, auditability, data ownership, and regulatory obligations.
- Review the recommendation during roadmap planning and before production readiness approval.

## Expected Outcome

Least-privilege tests and cross-tenant authorization tests pass.

## Suggested Evidence

- Approved architecture or product decision record
- Implementation backlog and dependency map
- Security, data, and operational readiness review
- Automated test and monitoring evidence
- Runbook and ownership entry in the service catalog

---

**Normative specification:** [Module 06](../modules/06-role-based-access-control.md)
