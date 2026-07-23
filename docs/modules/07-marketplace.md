# 7 Marketplace Module

Module ID: MKT

---

# 7.1 Purpose

The Marketplace module enables organizations to discover, publish, negotiate and execute commercial opportunities.

Unlike a traditional marketplace, CommodityTrade supports both supply-driven and demand-driven trading.

The marketplace supports:

- Public Listings
- Private Listings
- Buyer Requirements
- RFQs
- RFPs
- Tenders
- Auctions
- Future Production
- Long-Term Supply Opportunities
- Intelligent Matching

Every marketplace opportunity can ultimately become a Deal Workspace.

---

# 7.2 Marketplace Types

The platform supports four marketplace models.

## Public Marketplace

Visible to all verified organizations.

## Private Marketplace

Visible only to invited organizations.

## Restricted Marketplace

Visible according to business rules.

Examples

Country

Commodity

Verification Level

Organization Type

Certifications

Relationship Status

## Direct Invitation

No marketplace visibility.

Opportunity exists only between invited participants.

---

# 7.3 Marketplace Opportunity Types

The following opportunity types shall be supported.

Supply Listing

Inventory Listing

Future Production

Auction

Open Offer

Private Offer

Buyer Requirement

RFQ

RFP

Tender

Long-Term Supply Opportunity

Framework Agreement Invitation

---

# 7.4 Listing Lifecycle

Draft

↓

Pending Validation

↓

Published

↓

Negotiation

↓

Reserved

↓

Contracted

↓

Completed

↓

Archived

Alternative paths

Cancelled

Expired

Suspended

Rejected

---

# Functional Requirements

## Listing Creation

### FR-MKT-001

Verified suppliers shall be able to create listings.

---

### FR-MKT-002

Listings shall support:

Inventory

Future Production

Combined Inventory + Future Production

---

### FR-MKT-003

A listing shall include:

Listing Number

Title

Commodity

Grade

Specification

Quantity

Available Quantity

Minimum Order Quantity

Maximum Order Quantity

Unit of Measure

Origin Country

Storage Location

Delivery Location

Incoterms

Currency

Pricing Model

Availability Date

Expiry Date

Supplier Notes

Visibility

Status

---

### FR-MKT-004

Listings may include:

Images

Videos

Certificates

Laboratory Reports

Inspection Reports

Supporting Documents

Safety Documents

Technical Specifications

---

### FR-MKT-005

Suppliers may duplicate existing listings.

---

### FR-MKT-006

Suppliers may schedule future publication.

---

### FR-MKT-007

Listings may automatically expire.

---

### FR-MKT-008

Suppliers may pause listings.

---

### FR-MKT-009

Suppliers may archive listings.

---

### FR-MKT-010

Listings may support partial fulfilment.

Example

Available

10,000 MT

Buyer A purchases

2,000 MT

Remaining

8,000 MT

---

## Pricing

### FR-MKT-011

Listings shall support:

Fixed Price

Negotiable Price

Auction

Price On Application (POA)

Formula Pricing

Market Index Pricing

---

### FR-MKT-012

Formula pricing may reference:

LME

Platts

Fastmarkets

Internal Formula

Future pricing providers

---

### FR-MKT-013

Pricing may include:

Premium

Discount

Freight Adjustment

Insurance

Taxes

Handling

---

### FR-MKT-014

Multiple currencies shall be supported.

---

### FR-MKT-015

Currency conversion shall not modify agreed contract prices.

---

## Visibility

### FR-MKT-016

Listings may be Public.

---

### FR-MKT-017

Listings may be Private.

---

### FR-MKT-018

Listings may be Restricted.

Restrictions include:

Country

Commodity

Verification

Relationship

Invitation

Organization Type

Certification

ESG Status

---

### FR-MKT-019

Private listings shall require invitations.

---

### FR-MKT-020

Suppliers may invite multiple buyers.

---

### FR-MKT-021

Invitations may expire.

---

### FR-MKT-022

Invitation acceptance shall be recorded.

---

## Buyer Responses

### FR-MKT-023

Buyers may:

Request Information

Submit Offer

Negotiate

Reserve Quantity

Request Samples

Request Inspection

Accept Terms

Reject Opportunity

---

### FR-MKT-024

Suppliers may:

Accept

Reject

Counter

Invite to Deal Workspace

---

### FR-MKT-025

Every negotiation shall be preserved.

---

# 7.5 Buyer Requirements

Purpose

Allow buyers to publish procurement needs.

---

## Functional Requirements

### FR-MKT-026

Verified buyers may publish requirements.

---

### FR-MKT-027

Requirements include:

Commodity

Specification

Quantity

Unit

Destination

Delivery Window

Budget

Preferred Pricing

Payment Terms

Incoterms

Origin Preferences

Required Documents

Quality Standards

ESG Requirements

Supplier Qualifications

---

### FR-MKT-028

Requirements may be:

Public

Private

Restricted

---

### FR-MKT-029

Requirements may request:

Inventory

Future Production

Long-Term Supply

Auction Response

Tender

---

### FR-MKT-030

Suppliers may respond with:

Quotation

Alternative Offer

Counter Proposal

Future Production

Framework Agreement

---

### FR-MKT-031

Buyer responses include:

Accept

Reject

Counter

Shortlist

Request Clarification

Invite to Deal Workspace

---

# 7.6 RFQ Management

Purpose

Formal quotation requests.

---

### FR-MKT-032

Buyers may issue RFQs.

---

### FR-MKT-033

RFQs contain:

Submission Deadline

Required Documents

Pricing Instructions

Commercial Terms

Evaluation Criteria

Award Rules

---

### FR-MKT-034

Suppliers submit quotations.

---

### FR-MKT-035

RFQs may remain confidential.

---

### FR-MKT-036

Buyers compare quotations.

---

### FR-MKT-037

Comparison shall include:

Price

Delivery

Payment Terms

Certificates

Compliance

Supplier Rating

Historical Performance

---

# 7.7 RFP Management

### FR-MKT-038

Buyers may issue Requests for Proposal.

---

### FR-MKT-039

RFP responses support:

Technical Proposal

Commercial Proposal

Supporting Documents

Pricing

Implementation Plan

Exceptions

---

### FR-MKT-040

Responses may be scored.

---

# 7.8 Tender Management

### FR-MKT-041

The platform shall support sealed tenders.

---

### FR-MKT-042

Tender responses remain inaccessible until closing.

---

### FR-MKT-043

Tender opening shall be audited.

---

### FR-MKT-044

Evaluation criteria may include:

Technical

Commercial

Compliance

Experience

ESG

Delivery

Quality

Risk

---

### FR-MKT-045

Award recommendations may require approval workflows.

---

# 7.9 Auctions

Auction Types

English Auction

Reverse Auction

Dutch Auction

Sealed Bid Auction

Hybrid Auction

---

### FR-MKT-046

Suppliers may create auctions.

---

### FR-MKT-047

Buyers submit bids.

---

### FR-MKT-048

Bid history shall be immutable.

---

### FR-MKT-049

Auction extensions may occur when bids arrive near closing.

---

### FR-MKT-050

Reserve prices shall remain confidential.

---

### FR-MKT-051

Winning bidders enter Deal Workspace.

---

# 7.10 Negotiation Engine

### FR-MKT-052

Negotiations occur exclusively inside Deal Workspaces.

---

### FR-MKT-053

Negotiation history is immutable.

---

### FR-MKT-054

Negotiable items include:

Price

Quantity

Delivery

Payment Terms

Incoterms

Inspection Requirements

Contract Terms

Packaging

Shipping Schedule

Insurance

---

### FR-MKT-055

Each counter-offer receives a version number.

---

### FR-MKT-056

Users may compare offer versions.

---

# 7.11 Intelligent Matching

### FR-MKT-057

The platform shall automatically match supply with demand.

---

### FR-MKT-058

Matching criteria include:

Commodity

Grade

Quantity

Country

Incoterms

Pricing

Production Schedule

Supplier Rating

Buyer Rating

Relationship

Historical Trading

Certification

Capacity

---

### FR-MKT-059

Users receive notifications when matching opportunities become available.

---

### FR-MKT-060

AI may recommend high-probability matches.

---

# 7.12 Saved Searches

### FR-MKT-061

Users may save searches.

---

### FR-MKT-062

Saved searches support alerts.

---

### FR-MKT-063

Alert frequencies:

Immediate

Daily

Weekly

Monthly

---

# 7.13 Watchlists

### FR-MKT-064

Users may watch:

Suppliers

Buyers

Listings

Requirements

Auctions

Contracts

Commodities

Countries

---

### FR-MKT-065

Watchlists generate notifications.

---

# Business Rules

## BR-MKT-001

Only verified suppliers may publish listings.

---

## BR-MKT-002

Only verified buyers may publish requirements.

---

## BR-MKT-003

Listings cannot exceed available inventory unless linked to future production.

---

## BR-MKT-004

Reserved quantities reduce available inventory immediately.

---

## BR-MKT-005

Private opportunities are invisible to unauthorized organizations.

---

## BR-MKT-006

Expired listings cannot receive offers.

---

## BR-MKT-007

Every accepted commercial opportunity creates a Deal Workspace.

---

## BR-MKT-008

Every marketplace action shall be recorded in the audit log.

---

# Acceptance Criteria

## AC-MKT-001

Given a verified supplier

When a listing is published

Then it becomes visible according to its configured visibility rules.

---

## AC-MKT-002

Given a buyer submits an offer

When the supplier accepts

Then a Deal Workspace is automatically created.

---

## AC-MKT-003

Given a listing has remaining quantity

When another buyer purchases

Then the remaining inventory is automatically recalculated.

---

## AC-MKT-004

Given a private listing

When an unauthorized organization searches

Then the listing shall not be visible.

---

**Companion guide:** [Implementation recommendations](../recommendations/07-marketplace-recommendations.md)
