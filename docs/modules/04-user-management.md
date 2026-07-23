# 4 User Management

## Overview

Users represent individuals accessing the platform.

A user may belong to multiple organizations.

---

## Functional Requirements

### FR-USR-001

Users shall have:

- First Name
- Last Name
- Email
- Mobile Number
- Preferred Language
- Time Zone
- Profile Image
- Status

---

### FR-USR-002

Users may belong to multiple organizations.

---

### FR-USR-003

A user shall have different roles in different organizations.

Example

Supplier A

Sales Manager

Buyer B

Procurement Director

Inspection Company

Read Only

---

### FR-USR-004

Users may accept or reject invitations.

---

### FR-USR-005

Organization administrators may invite users.

---

### FR-USR-006

Organization administrators may suspend users.

---

### FR-USR-007

Suspended users cannot access organization data.

---

### FR-USR-008

Users may configure:

- Language
- Currency
- Time Zone
- Notification Preferences
- Dashboard Layout

---

### FR-USR-009

Users may delegate authority.

Example

Finance Manager

Away for two weeks

Delegates payment approvals.

---

### FR-USR-010

Delegations shall have:

Start Date

End Date

Permissions

Scope

---

### FR-USR-011

Users may configure digital signatures.

---

### FR-USR-012

Users shall maintain activity history.

---

## Business Rules

### BR-USR-001

Email addresses shall be unique globally.

---

### BR-USR-002

Inactive users retain audit history.

---

### BR-USR-003

Deleted users shall become archived.

---

### BR-USR-004

Organization Owners cannot be deleted while ownership remains assigned.

---

---

**Companion guide:** [Implementation recommendations](../recommendations/04-user-management-recommendations.md)
