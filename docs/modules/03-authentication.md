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

---

**Companion guide:** [Implementation recommendations](../recommendations/03-authentication-recommendations.md)
