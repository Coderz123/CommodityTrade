# 11 Commercial Decisions & Negotiation Management

Module ID: NEG

---

# 11.1 Purpose

The Commercial Decisions & Negotiation module manages all commercial interactions between organizations before contractual commitment.

The module records:

- Offers
- Counter Offers
- Commercial Decisions
- Negotiation History
- Pricing Discussions
- Quantity Changes
- Delivery Changes
- Commercial Approvals
- Acceptance Decisions

Every commercial decision becomes part of the permanent audit history.

---

# 11.2 Design Principles

Commercial negotiations shall be:

- Transparent
- Auditable
- Versioned
- Permission Controlled
- Workflow Driven

Negotiations do not modify contracts directly.

Accepted negotiations become contractual inputs.

---

# 11.3 Negotiation Lifecycle

Initial Offer

↓

Counter Offer

↓

Commercial Review

↓

Internal Approval

↓

Accepted

↓

Contract Generation

Alternative Paths

Rejected

Expired

Cancelled

Withdrawn

---

# Functional Requirements

## Offers

### FR-NEG-001

Offers may originate from:

Marketplace Listings

Buyer Requirements

RFQs

RFPs

Tenders

Auctions

Private Invitations

Existing Deals

---

### FR-NEG-002

Offers shall contain:

Offer Number

Offer Date

Buyer

Supplier

Commodity

Grade

Quantity

Currency

Commercial Value

Pricing Method

Incoterms

Payment Terms

Validity Date

Delivery Schedule

Commercial Notes

Status

---

### FR-NEG-003

Offers may contain supporting documents.

---

### FR-NEG-004

Offers may contain attachments.

---

## Counter Offers

### FR-NEG-005

Organizations may submit counter offers.

---

### FR-NEG-006

Counter offers may modify:

Price

Quantity

Delivery Window

Incoterms

Payment Terms

Packaging

Inspection Requirements

Insurance

Commercial Conditions

---

### FR-NEG-007

Every counter offer creates a new version.

---

### FR-NEG-008

Previous versions remain immutable.

---

### FR-NEG-009

Users may compare versions.

---

## Version Comparison

### FR-NEG-010

The platform shall highlight differences between versions.

Examples

Price changed

Quantity increased

Delivery delayed

Payment Terms modified

Documents added

Conditions removed

---

### FR-NEG-011

AI shall summarize commercial changes.

---

## Commercial Approvals

### FR-NEG-012

Organizations may require internal approval before accepting offers.

---

### FR-NEG-013

Approval chains are workflow-driven.

---

### FR-NEG-014

Approval rules may depend on:

Deal Value

Commodity

Customer

Country

Margin

Risk

ESG

Supplier Rating

Buyer Rating

---

### FR-NEG-015

Commercial approval decisions include:

Approve

Reject

Return

Escalate

Delegate

---

## Offer Expiry

### FR-NEG-016

Offers may expire automatically.

---

### FR-NEG-017

Expired offers become read-only.

---

### FR-NEG-018

Suppliers may extend offer validity.

---

## Acceptance

### FR-NEG-019

Accepted offers automatically initiate contract generation.

---

### FR-NEG-020

Acceptance creates an immutable commercial agreement record.

---

## Negotiation Workspace

### FR-NEG-021

Negotiations occur inside Deal Workspaces.

---

### FR-NEG-022

Negotiation discussions support:

Messages

Attachments

Mentions

Document References

AI Summaries

---

### FR-NEG-023

Negotiation history shall be searchable.

---

## Pricing Models

### FR-NEG-024

Supported pricing models include:

Fixed Price

Negotiated Price

Price on Application (POA)

Formula Price

Market Index Price

Cost Plus

Tiered Pricing

Volume Discounts

---

### FR-NEG-025

Formula pricing supports configurable reference data sources.

---

## Commercial Conditions

### FR-NEG-026

Organizations may define reusable commercial condition templates.

Examples

Minimum Order Quantity

Payment Terms

Inspection Requirements

Penalty Clauses

Force Majeure

Tolerance Levels

Delivery Obligations

---

### FR-NEG-027

Commercial conditions may be accepted individually or as a package.

---

## AI Assistance

### FR-NEG-028

AI may identify unusual pricing.

---

### FR-NEG-029

AI may recommend negotiation strategies based on historical data.

---

### FR-NEG-030

AI may identify commercially significant deviations from standard terms.

---

## Business Rules

### BR-NEG-001

Accepted offers become immutable.

---

### BR-NEG-002

Negotiation history cannot be deleted.

---

### BR-NEG-003

Offer version numbers are sequential.

---

### BR-NEG-004

Accepted commercial terms become inputs to contract generation.

---

### BR-NEG-005

Rejected offers remain part of the permanent audit history.

---

# Acceptance Criteria

### AC-NEG-001

Given a supplier submits an offer

When the buyer counters with a revised quantity

Then a new offer version shall be created and linked to the previous version.

---

### AC-NEG-002

Given an offer expires

When a buyer attempts to accept it

Then the system shall prevent acceptance and display the expiry status.

---

### AC-NEG-003

Given an offer is approved by all required approvers

When the final approval is recorded

Then the system shall enable contract generation using the accepted commercial terms.

---

**Companion guide:** [Implementation recommendations](../recommendations/11-commercial-decisions-and-negotiation-management-recommendations.md)
