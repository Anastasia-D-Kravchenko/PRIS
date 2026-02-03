# 🏠 Property Rental Inspection System (PRIS)

> A comprehensive database solution for overseeing the planning, execution, and monitoring of rental property inspections.

## 📋 System Overview

The **Property Rental Inspection System** is designed for property management companies to digitize the inspection lifecycle. It streamlines the connection between properties, tenants, staff, and external vendors while maintaining a rigorous audit trail of maintenance needs.

---

## 🏗️ Core Entities & Attributes

### Property & Units

* **Property**: Tracks physical assets.
* *Attributes:* Street Address, Building Type (Single-family, Condo, etc.), Year of Construction.


* **Unit**: Specific rentable spaces within a property.
* *Attributes:* Unit Number (e.g., 101, B), Bedroom/Bathroom count, Rental Status (Occupied/Vacant).



### People & Roles

* **Tenant**: Residents currently leasing units.
* *Attributes:* Name, Contact Info, Lease Start/End dates.


* **Inspector (Staff)**: Internal team members performing the reviews.
* *Attributes:* Specialty, Contact Info, Unique Staff ID.



### Inspection Configuration

* **Inspection Type**: Categories such as `Move-In`, `Quarterly`, or `Move-Out`.
* **Checklist Item**: Granular points of inspection (e.g., "Smoke Detector Functionality", "Wall Condition") with defined rating scales.

---

## 📝 Process & Documentation

The system follows a linear workflow from scheduling to reporting:

1. **Scheduled Inspection**: Links a **Unit** to an **Inspector**.
* *Statuses:* `Scheduled`, `Completed`, `Canceled`.


2. **Inspection Report**: The primary document generated upon completion, summarizing the overall property condition.
3. **Checklist Item Response**: The granular data entry point.
* *Data:* Numerical Rating (1-5), Notes, and Status (`Pass`, `Fail`, or `Maintenance Required`).


4. **Photo/Document**: File paths for visual evidence (e.g., JPG of a cracked tile) linked directly to a **Checklist Item Response**.

---

## 🔧 Maintenance & Monitoring

When an inspection fails, the system transitions into the maintenance phase:

| Entity | Description |
| --- | --- |
| **Maintenance Request** | Logs issues with `Urgent` or `Routine` priority. Can be triggered by an Inspection Report or a Tenant. |
| **Repair Vendor** | External businesses (Plumbing, HVAC, etc.) assigned to specific Maintenance Requests. |

---

## ⚙️ Business Logic Requirements

To ensure data integrity and operational efficiency, the following database objects are required:

### ⚡ Triggers

* **Unit Status Automation**: Automatically toggle unit status between `Vacant` and `Occupied` based on tenant lease updates.
* **Double-Booking Prevention**: Ensure an Inspector is not assigned to two different properties at the same time.

### 🔄 Cursors & Procedures

* **Maintenance Budgeting**: A cursor-based process to iterate through all `Urgent` maintenance requests to generate monthly expenditure projections.
* **Vendor Assignment**: Logic to match maintenance categories (e.g., "Plumbing") with the appropriate Vendor specialty.

---

## 🗄️ Database Relationships Summary

* **One-to-Many**: Property ➔ Units
* **Many-to-Many**: Inspection Type ↔ Checklist Items (A checklist item can appear on multiple inspection types).
* **One-to-One**: Scheduled Inspection ➔ Inspection Report.
* **Many-to-Many**: Maintenance Request ↔ Repair Vendors.