# 2 Business Domain Model

Module ID: DOM

Version: 1.0

Status: Draft

---

# 1. Purpose

The Business Domain Model defines the core business entities that make up the CommodityTrade platform and the relationships between them.

This document is the foundation for:

- Product Requirements
- Database Design
- API Design
- User Interface
- Business Rules
- Security Model
- Workflow Engine
- Reporting
- AI Services

No implementation should begin before this document is agreed upon.

---

# 2. Domain Principles

The domain model follows these principles:

- Every business object has a unique identity.
- Every business action is auditable.
- Every transaction belongs to organizations.
- Every workflow is configurable.
- Every document is versioned.
- Every approval is recorded.
- Every state transition is traceable.
- Business rules are configurable where appropriate.
- AI augments but never overrides workflow governance.

---

# 3. Core Domains

The platform consists of the following bounded domains.

## Identity & Access

Responsible for:

- Authentication
- Authorization
- Users
- Roles
- Permissions
- Sessions
- MFA
- API Keys

Core Entities

- User
- Role
- Permission
- UserSession
- LoginHistory
- APIClient
- RefreshToken

---

## Organization Domain

Represents companies using the platform.

Core Entities

- Organization
- OrganizationProfile
- OrganizationAddress
- Branch
- Department
- Contact
- BankAccount
- TaxRegistration
- Certification
- Accreditation

Organization Types

- Supplier
- Buyer
- Trading Company
- Logistics Provider
- Laboratory
- Inspection Company
- Freight Forwarder
- Customs Broker
- Insurance Company
- Bank
- Escrow Provider
- Platform Administrator

Organizations may perform multiple roles simultaneously.

---

## Commodity Domain

Represents all tradable commodities.

Entities

- Commodity
- CommodityCategory
- CommodityGroup
- CommoditySpecification
- CommodityGrade
- QualityStandard
- UnitOfMeasure

Example

Commodity

Copper Cathodes

Grade

LME Grade A

Category

Base Metals

---

## Inventory Domain

Represents physical inventory.

Entities

- InventoryItem
- InventoryLot
- Warehouse
- StorageLocation
- StockMovement
- Reservation
- Allocation

Inventory States

- Available
- Reserved
- Sold
- Shipped
- Delivered
- Cancelled

---

## Future Production Domain

Represents commodities not yet produced.

Entities

- ProductionPlan
- ProductionAllocation
- ProductionSchedule
- ProductionMilestone
- Forecast

States

- Planned
- Scheduled
- In Production
- Delayed
- Ready
- Completed

---

## Marketplace Domain

Represents commercial opportunities.

Entities

- Listing
- Requirement
- Auction
- RFQ
- RFP
- Tender
- Offer
- CounterOffer
- Invitation

Visibility

- Public
- Private
- Restricted

---

## CRM Domain

Business relationships.

Entities

- BusinessRelationship
- Customer
- SupplierRelationship
- Rating
- Notes
- PerformanceScore
- BlacklistEntry

Relationship Types

- Preferred
- Approved
- Strategic
- Prospect
- Suspended
- Blacklisted

---

## Deal Domain

Represents a commercial transaction.

The Deal is the central aggregate of the system.

Entities

- Deal
- DealParticipant
- DealWorkspace
- DealTimeline
- DealActivity
- DealMilestone
- DealStatus

States

- Draft
- Negotiation
- Pending Approval
- Contracted
- In Progress
- Shipping
- Delivered
- Completed
- Cancelled
- Disputed

---

## Workflow Domain

Responsible for orchestration.

Entities

- Workflow
- WorkflowTemplate
- WorkflowInstance
- WorkflowStage
- WorkflowTask
- Approval
- EscalationRule
- SLA
- BusinessRule

Workflow Owners

- Supplier
- Buyer
- Platform

---

## Contract Domain

Entities

- Contract
- ContractVersion
- Amendment
- ContractClause
- PricingSchedule
- DeliverySchedule

Contract Types

- Spot
- Long-Term
- Master Agreement
- Framework Agreement

---

## Document Domain

Entities

- Document
- DocumentVersion
- DocumentTemplate
- DocumentApproval
- Signature
- Attachment

Document Categories

- Commercial
- Financial
- Logistics
- Quality
- Compliance
- Legal

---

## Payment Domain

Entities

- Payment
- Invoice
- ProformaInvoice
- CreditNote
- EscrowTransaction
- LetterOfCredit
- DocumentaryCollection
- Settlement

Payment States

- Pending
- Authorized
- Paid
- Partially Paid
- Overdue
- Refunded

---

## Logistics Domain

Entities

- Shipment
- Container
- Vehicle
- Driver
- Route
- Port
- Carrier
- Delivery
- TrackingEvent

Shipment States

- Planned
- Booked
- Collected
- In Transit
- Customs
- Delivered

---

## Quality Domain

Entities

- Inspection
- LaboratoryTest
- Sample
- Certificate
- QualityResult
- NonConformance

---

## Compliance Domain

Entities

- ComplianceCheck
- SanctionScreening
- RegulatoryRequirement
- ESGAssessment
- AuditFinding

---

## Messaging Domain

Entities

- Conversation
- Message
- Attachment
- Mention
- ReadReceipt

Messages belong to Deal Workspaces.

---

## Notification Domain

Entities

- Notification
- NotificationPreference
- Subscription
- Alert
- SavedSearch

---

## AI Domain

Entities

- AIConversation
- AIRecommendation
- AIInsight
- OCRExtraction
- ContractAnalysis
- WorkflowPrediction
- RiskAssessment

AI never modifies business records directly.

---

## Reporting Domain

Entities

- Dashboard
- Report
- KPI
- AnalyticsSnapshot
- ScheduledReport

---

## Administration Domain

Entities

- SystemConfiguration
- FeatureFlag
- OrganizationSettings
- AuditLog
- JobQueue
- Integration

---

# 4. Aggregate Roots

The following are aggregate roots.

Organization

User

Commodity

InventoryItem

ProductionPlan

Requirement

Listing

Deal

Workflow

Contract

Shipment

Payment

Inspection

Document

Notification

AuditLog

All child entities are modified through their aggregate root.

---

# 5. Domain Relationships

Organization

├── Users

├── Inventory

├── Listings

├── Requirements

├── Contracts

├── Shipments

├── Payments

├── Workflows

├── Documents

└── Reports

Deal

├── Contract

├── Workflow

├── Shipment

├── Payments

├── Messages

├── Documents

├── Quality

├── Timeline

└── Audit Log

Inventory

├── Lots

├── Reservations

├── Allocations

└── Quality Certificates

Requirement

├── Offers

├── Invitations

├── Workflow

└── Deal

---

# 6. Universal Business Rules

Every entity shall include:

- UUID
- Created Date
- Created By
- Updated Date
- Updated By
- Version Number
- Status
- Audit Metadata

Soft deletion shall be used unless prohibited by regulation.

No business record shall be permanently deleted without administrator authorization and audit logging.

---

# 7. Multi-Tenancy

The platform is a shared global marketplace.

Organizations are isolated through a tenant-aware security model.

Each business record is associated with one or more owning organizations.

Cross-organization visibility exists only when explicitly granted through:

- Marketplace listings
- Invitations
- Deal Workspaces
- Shared documents
- Approved workflows

---

# 8. Domain Events

Every significant business action publishes a domain event.

Examples:

OrganizationRegistered

OrganizationVerified

UserInvited

ListingPublished

RequirementCreated

OfferSubmitted

OfferAccepted

AuctionClosed

DealCreated

WorkflowStarted

ApprovalGranted

DocumentUploaded

DocumentApproved

PaymentReceived

ShipmentBooked

ShipmentDelivered

InspectionCompleted

DisputeOpened

DisputeResolved

AIRecommendationGenerated

Each event is immutable and retained for audit and integration purposes.

---

# 9. Extensibility

The domain model shall support future extensions without breaking existing functionality.

Potential future domains include:

- Commodity Exchange Integration
- Carbon Credit Trading
- Blockchain Document Verification
- IoT Warehouse Monitoring
- Vessel Tracking
- Commodity Price Intelligence
- Hedging & Derivatives
- Sustainability Reporting
- Predictive Supply Chain Analytics

---

**Companion guide:** [Implementation recommendations](../recommendations/02-business-domain-model-recommendations.md)
