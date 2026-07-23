# Module 03 Recommendation — Enterprise Identity Provider

**Source module:** [3 Authentication Module](../modules/03-authentication.md)

## Recommendation

Centralize authentication through an enterprise identity service supporting MFA, federation, passwordless access, session governance, and risk-based step-up authentication.

## Implementation Priorities

1. Adopt OIDC/OAuth 2.0 and SAML federation where required.
2. Separate authentication from authorization.
3. Implement centralized session revocation and device/risk context.
4. Instrument authentication events for audit and threat detection.

## Governance and Controls

- Assign an accountable capability owner and technical owner.
- Record material design choices as Architecture Decision Records.
- Define measurable service levels, risks, dependencies, and adoption metrics.
- Validate tenant isolation, security, auditability, data ownership, and regulatory obligations.
- Review the recommendation during roadmap planning and before production readiness approval.

## Expected Outcome

SSO, MFA, recovery, session, and federation flows pass security testing.

## Suggested Evidence

- Approved architecture or product decision record
- Implementation backlog and dependency map
- Security, data, and operational readiness review
- Automated test and monitoring evidence
- Runbook and ownership entry in the service catalog

---

**Normative specification:** [Module 03](../modules/03-authentication.md)
