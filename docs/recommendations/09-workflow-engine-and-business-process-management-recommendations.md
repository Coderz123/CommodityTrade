# Module 09 Recommendation — Shared Workflow and Policy Platform

**Source module:** [9 Workflow Engine & Business Process Management](../modules/09-workflow-engine-and-business-process-management.md)

## Recommendation

Implement workflow execution as a shared platform service, with versioned templates, durable state, SLA timers, approvals, escalation, and policy evaluation.

## Implementation Priorities

1. Use BPMN-compatible concepts without coupling to one vendor.
2. Separate workflow orchestration from domain business truth.
3. Version templates and bind executions to the effective version.
4. Publish task, approval, SLA, and workflow lifecycle events.

## Governance and Controls

- Assign an accountable capability owner and technical owner.
- Record material design choices as Architecture Decision Records.
- Define measurable service levels, risks, dependencies, and adoption metrics.
- Validate tenant isolation, security, auditability, data ownership, and regulatory obligations.
- Review the recommendation during roadmap planning and before production readiness approval.

## Expected Outcome

Interrupted workflows recover without losing tasks, timers, or audit history.

## Suggested Evidence

- Approved architecture or product decision record
- Implementation backlog and dependency map
- Security, data, and operational readiness review
- Automated test and monitoring evidence
- Runbook and ownership entry in the service catalog

---

**Normative specification:** [Module 09](../modules/09-workflow-engine-and-business-process-management.md)
