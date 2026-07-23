# 6 Role-Based Access Control (RBAC)

## Overview

Authorization is based on permissions assigned through roles.

The platform shall provide:

- System roles
- Organization roles
- Custom roles

---

## System Roles

Platform Administrator

Compliance Administrator

Support Administrator

Finance Administrator

Marketplace Administrator

---

## Organization Roles

Owner

Director

Sales Manager

Sales Representative

Procurement Manager

Finance Manager

Logistics Manager

Compliance Officer

Document Administrator

Quality Manager

Warehouse Manager

Read Only

---

## Functional Requirements

### FR-RBAC-001

Permissions shall be assignable at role level.

---

### FR-RBAC-002

Organizations may create custom roles.

---

### FR-RBAC-003

Permissions may be granted or denied individually.

---

### FR-RBAC-004

Permissions may be restricted by module.

---

### FR-RBAC-005

Permissions may be restricted by workflow stage.

---

### FR-RBAC-006

Permissions may be restricted by department.

---

### FR-RBAC-007

Permissions may be restricted by organization.

---

### FR-RBAC-008

Every API endpoint shall validate permissions before execution.

---

## Business Rules

### BR-RBAC-001

Permission evaluation follows the principle of least privilege.

---

### BR-RBAC-002

Organization Owners cannot remove their own ownership without assigning another owner.

---

### BR-RBAC-003

Platform Administrators may not impersonate users without creating an audit record.

---

**Companion guide:** [Implementation recommendations](../recommendations/06-role-based-access-control-recommendations.md)
