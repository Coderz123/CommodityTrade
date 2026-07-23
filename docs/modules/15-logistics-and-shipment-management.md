# 15 Logistics & Shipment Management

Module ID: LOG

---

# 15.1 Purpose

The Logistics & Shipment Management module manages the planning, execution, monitoring, and completion of commodity movements from origin to destination.

The module supports:

- Shipment Planning
- Transport Booking
- Multi-Leg Shipments
- Incoterms Execution
- Freight Management
- Carrier Management
- Container Management
- Customs Coordination
- Delivery Tracking
- Proof of Delivery
- Shipment Visibility
- Logistics Documentation

The module integrates with:

- Deal Workspace
- Contracts
- Inventory
- Production
- Workflow Engine
- Quality
- Payments
- Documents
- External Logistics Providers

---

# 15.2 Design Principles

Shipments shall be:

- Traceable
- Auditable
- Workflow Driven
- Event Based
- Milestone Managed
- Multi-Party
- Document Linked

Every shipment movement generates a logistics event.

---

# 15.3 Shipment Types

The platform shall support:

Domestic Shipment

Export Shipment

Import Shipment

Cross-Border Shipment

Inter-Warehouse Transfer

Multi-Leg Shipment

Partial Shipment

Consolidated Shipment

Split Shipment

Return Shipment

Replacement Shipment

Drop Shipment

---

# 15.4 Transport Modes

Road

Rail

Sea

Air

Pipeline

Courier

Intermodal

Future Transport Types

---

# 15.5 Shipment Lifecycle

Planned

↓

Booked

↓

Ready for Pickup

↓

Collected

↓

In Transit

↓

Port / Terminal Processing

↓

Customs Clearance

↓

Destination Arrival

↓

Delivered

↓

Proof of Delivery

↓

Completed

Alternative States

Delayed

Held

Cancelled

Returned

Lost

Damaged

Disputed

---

# Functional Requirements

## Shipment Creation

### FR-LOG-001

Shipments may be created from:

Contracts

Deals

Inventory Allocations

Production Allocations

Warehouse Transfers

Returns

Manual Creation

---

### FR-LOG-002

Every shipment shall have a globally unique shipment number.

---

### FR-LOG-003

Shipment numbering shall be configurable.

---

### FR-LOG-004

Shipment records include:

Shipment Number

Deal

Contract

Origin

Destination

Transport Mode

Carrier

Incoterms

Commodity

Quantity

Weight

Volume

Status

Planned Dates

Actual Dates

---

## Shipment Planning

### FR-LOG-005

Organizations may define shipment plans.

---

### FR-LOG-006

Plans may contain multiple shipment legs.

---

### FR-LOG-007

Each shipment leg includes:

Origin

Destination

Carrier

Mode

Estimated Departure

Estimated Arrival

Actual Departure

Actual Arrival

Distance

Transit Time

---

### FR-LOG-008

Shipment dependencies shall be configurable.

---

## Incoterms

### FR-LOG-009

The platform shall support all current Incoterms.

Examples

EXW

FCA

FOB

CFR

CIF

CPT

CIP

DAP

DPU

DDP

---

### FR-LOG-010

Incoterms determine responsibility for:

Transport

Insurance

Risk Transfer

Export Clearance

Import Clearance

Delivery

---

### FR-LOG-011

Workflow routing shall adapt based on Incoterms.

---

## Carriers

### FR-LOG-012

Organizations may maintain carrier records.

---

### FR-LOG-013

Carrier profiles include:

Name

Registration

Countries Served

Transport Modes

Insurance

Licenses

Performance Metrics

Status

---

### FR-LOG-014

Carriers may participate in Deal Workspaces.

---

## Freight Forwarders

### FR-LOG-015

Freight forwarders may coordinate shipments.

---

### FR-LOG-016

Forwarders shall receive only assigned shipment tasks.

---

## Containers

### FR-LOG-017

The platform shall support containerized shipments.

---

### FR-LOG-018

Container records include:

Container Number

Container Type

Seal Number

Status

Weight

Contents

Current Location

---

### FR-LOG-019

Containers may be linked to multiple shipment legs.

---

## Vehicles

### FR-LOG-020

Road transport may include vehicle records.

---

### FR-LOG-021

Vehicle records include:

Registration Number

Type

Capacity

Driver

Status

GPS Reference

---

## Drivers

### FR-LOG-022

Driver records include:

Name

License

Contact Details

Employer

Status

---

### FR-LOG-023

Driver assignments shall be tracked historically.

---

## Customs

### FR-LOG-024

Export shipments may require customs clearance.

---

### FR-LOG-025

Import shipments may require customs clearance.

---

### FR-LOG-026

Customs brokers may participate in Deal Workspaces.

---

### FR-LOG-027

Required customs documentation shall be workflow-controlled.

---

## Shipment Milestones

### FR-LOG-028

Shipment milestones include:

Booked

Collected

Loaded

Departed

Port Arrival

Customs Cleared

In Transit

Destination Arrival

Delivered

Proof of Delivery

---

### FR-LOG-029

Milestone completion updates workflow progress automatically.

---

### FR-LOG-030

Milestones generate timeline events.

---

## Proof of Delivery

### FR-LOG-031

Deliveries may require proof of delivery.

---

### FR-LOG-032

Proof of delivery may include:

Signature

Photographs

GPS Coordinates

Timestamp

Documents

Comments

---

### FR-LOG-033

Completed proof of delivery automatically updates Deal status.

---

## Logistics Documents

### FR-LOG-034

Shipments may reference:

Packing Lists

Bills of Lading

Air Waybills

CMRs

Delivery Notes

Export Documents

Import Documents

Insurance Certificates

Inspection Certificates

---

### FR-LOG-035

All logistics documents integrate with the Document module.

---

## Shipment Tracking

### FR-LOG-036

Shipment status shall be visible in real time where supported by integration providers.

---

### FR-LOG-037

Location history shall be retained.

---

### FR-LOG-038

Estimated arrival times shall be recalculated as new logistics events are received.

---

## Exceptions

### FR-LOG-039

Logistics exceptions include:

Delay

Damage

Loss

Container Hold

Port Congestion

Weather

Mechanical Failure

Customs Hold

Documentation Issue

---

### FR-LOG-040

Exceptions automatically create workflow tasks.

---

### FR-LOG-041

Critical exceptions may create Cases for investigation and resolution.

---

## Multi-Shipment Deals

### FR-LOG-042

A Deal may contain multiple shipments.

---

### FR-LOG-043

Each shipment maintains an independent lifecycle while contributing to overall Deal progress.

---

## AI Assistance

### FR-LOG-044

AI may predict shipment delays.

---

### FR-LOG-045

AI may recommend alternative transport routes.

---

### FR-LOG-046

AI may identify high-risk logistics events.

---

### FR-LOG-047

AI may estimate arrival times based on historical performance and current events.

---

## Audit

### FR-LOG-048

Every logistics event shall generate an immutable audit record.

---

### FR-LOG-049

Shipment history shall remain permanently accessible according to retention policies.

---

## Business Rules

### BR-LOG-001

Every shipment shall reference an active Deal and governing Contract unless explicitly configured as an internal transfer.

---

### BR-LOG-002

Shipment responsibilities shall be derived from the agreed Incoterms unless overridden by an approved contractual amendment.

---

### BR-LOG-003

Shipment milestone completion shall automatically update associated workflow stages, Deal progress, and contractual obligations where applicable.

---

### BR-LOG-004

Customs-dependent shipments shall not progress beyond export or import checkpoints until mandatory documentation has been approved.

---

### BR-LOG-005

Proof of Delivery shall be required before a shipment can transition to Completed when mandated by the governing contract or workflow.

---

### BR-LOG-006

Logistics events received from external tracking providers shall be preserved as immutable source events and may not be edited manually.

---

### BR-LOG-007

Shipment cancellations shall preserve all historical planning, booking, and logistics events for audit purposes.

---

### BR-LOG-008

Multi-leg shipments shall maintain independent milestone histories while contributing to a consolidated shipment status visible within the Deal Workspace.

---

# Acceptance Criteria

### AC-LOG-001

Given a Contract requires three scheduled deliveries

When shipment planning is completed

Then three independent shipment records shall be created and linked to the same Deal and Contract.

---

### AC-LOG-002

Given a shipment reaches the customs clearance stage

When mandatory export documentation has not been approved

Then the workflow shall prevent progression until the required documents are available.

---

### AC-LOG-003

Given a carrier reports a shipment delay

When the delay event is received

Then the Deal timeline shall be updated, affected participants notified, and AI shall recalculate the estimated delivery date.

---

### AC-LOG-004

Given a shipment requires Proof of Delivery

When the recipient signs electronically and GPS coordinates are recorded

Then the shipment shall transition to Delivered, the Proof of Delivery shall be stored in the Document repository, and the associated Deal workflow shall advance automatically.

---

**Companion guide:** [Implementation recommendations](../recommendations/15-logistics-and-shipment-management-recommendations.md)
