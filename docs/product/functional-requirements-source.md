# Functional Requirements

Version: 1.0

Status: Draft

---

# 1 Purpose

This document defines the functional behaviour of every module within the CommodityTrade platform.

Each requirement is uniquely identified for traceability.

Requirement IDs follow the format:

FR-xxxx

Business Rules follow:

BR-xxxx

Acceptance Criteria follow:

AC-xxxx

---

# 2 Functional Modules

| Module | Prefix |
|---------|---------|
|Authentication|AUTH|
|Users|USR|
|Organizations|ORG|
|Marketplace|MKT|
|Inventory|INV|
|Future Production|PROD|
|Procurement|PROC|
|Workflow|WF|
|Deals|DEAL|
|Contracts|CON|
|Documents|DOC|
|Payments|PAY|
|Logistics|LOG|
|Quality|QA|
|Messaging|MSG|
|Notifications|NOT|
|AI|AI|
|Administration|ADM|
|Reporting|REP|

---

# 3 Authentication Module

## Overview

The Authentication module provides secure access to the platform.

Authentication is organization-aware.

Every authenticated session belongs to:

- User
- Organization
- Device
- Session

---

## Functional Requirements

### FR-AUTH-001

The system shall support user authentication using email address and password.

---

### FR-AUTH-002

Passwords shall never be stored in plain text.

---

### FR-AUTH-003

Passwords shall be hashed using a modern adaptive hashing algorithm.

---

### FR-AUTH-004

The platform shall support Multi-Factor Authentication.

Supported methods include:

- Authenticator App
- Email OTP

Future:

- SMS OTP
- Passkeys
- Hardware Security Keys

---

### FR-AUTH-005

Users shall be able to reset forgotten passwords.

---

### FR-AUTH-006

Password reset links shall expire.

---

### FR-AUTH-007

Users shall be able to change their passwords.

---

### FR-AUTH-008

Platform administrators may require password changes.

---

### FR-AUTH-009

The first login for administrator accounts shall require password replacement.

---

### FR-AUTH-010

Sessions shall automatically expire after configurable inactivity.

---

### FR-AUTH-011

Users may view active sessions.

---

### FR-AUTH-012

Users may terminate active sessions.

---

### FR-AUTH-013

Administrators may terminate user sessions.

---

### FR-AUTH-014

Failed login attempts shall be recorded.

---

### FR-AUTH-015

Accounts shall be temporarily locked after configurable failed login attempts.

---

### FR-AUTH-016

Authentication events shall be audited.

---

## Business Rules

### BR-AUTH-001

Passwords shall meet configurable complexity rules.

---

### BR-AUTH-002

Passwords shall not match previously used passwords.

---

### BR-AUTH-003

Password expiration policies shall be configurable.

---

### BR-AUTH-004

Authentication tokens shall be revocable.

---

### BR-AUTH-005

Users may belong to multiple organizations.

The active organization shall determine permissions.

---

## Acceptance Criteria

### AC-AUTH-001

Given valid credentials

When login succeeds

Then the user enters the selected organization.

---

### AC-AUTH-002

Given an incorrect password

When login is attempted

Then authentication fails.

---

### AC-AUTH-003

Given an expired session

When an API request is made

Then HTTP 401 shall be returned.

---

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

# 5 Organization Module

## Overview

Organizations represent legal business entities.

---

## Functional Requirements

### FR-ORG-001

Organizations shall register with:

Legal Name

Trading Name

Registration Number

Tax Number

Country

Primary Address

Website

Primary Contact

Organization Type

---

### FR-ORG-002

Organizations may perform multiple business roles.

Example

Supplier

Buyer

Logistics Provider

Inspection Company

---

### FR-ORG-003

Organizations shall maintain multiple addresses.

Examples

Registered Office

Warehouse

Mine

Factory

Shipping Yard

Billing Address

---

### FR-ORG-004

Organizations shall maintain multiple bank accounts.

---

### FR-ORG-005

Organizations shall upload:

Company Registration

Tax Certificates

Licenses

Insurance

Accreditations

Certifications

---

### FR-ORG-006

Organizations require platform verification before unrestricted marketplace participation.

---

### FR-ORG-007

Administrators may approve:

Supplier Verification

Buyer Verification

Laboratory Verification

Inspection Company Verification

Bank Verification

Logistics Verification

---

### FR-ORG-008

Verification status shall be visible.

Statuses

Pending

Verified

Rejected

Suspended

Expired

---

### FR-ORG-009

Organizations may define custom workflow templates.

---

### FR-ORG-010

Organizations may define document templates.

---

### FR-ORG-011

Organizations may define approval hierarchies.

---

### FR-ORG-012

Organizations may configure procurement policies.

---

### FR-ORG-013

Organizations may configure selling procedures.

---

### FR-ORG-014

Organizations may configure mandatory workflow stages.

---

### FR-ORG-015

Organizations may maintain departments.

Example

Sales

Finance

Logistics

Compliance

Quality

Production

Procurement

Executive

---

## Business Rules

### BR-ORG-001

Only verified suppliers may publish inventory.

---

### BR-ORG-002

Only verified buyers may publish procurement requirements.

---

### BR-ORG-003

Verification expiry shall trigger notifications.

---

### BR-ORG-004

Suspended organizations cannot create new deals.

---

### BR-ORG-005

Existing deals remain accessible during suspension unless blocked by a platform administrator for legal or compliance reasons.

---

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
