-- Created by Redgate Data Modeler (https://datamodeler.redgate-platform.com)
-- Last modification date: 2025-12-15 13:29:22.033

-- tables
-- Table: Address
CREATE TABLE Address (
    id integer  NOT NULL,
    address varchar2(255)  NOT NULL,
    city varchar2(100)  NOT NULL,
    zipCode char(6)  NOT NULL,
    CONSTRAINT Address_pk PRIMARY KEY (id)
) ;

-- Table: Checklist_Item
CREATE TABLE Checklist_Item (
    id integer  NOT NULL,
    itemText varchar2(255)  NOT NULL,
    ratingScale varchar2(50)  NULL,
    CONSTRAINT Checklist_Item_pk PRIMARY KEY (id)
) ;

-- Table: Checklist_Item_Response
CREATE TABLE Checklist_Item_Response (
    id integer  NOT NULL,
    checklist_Item_id integer  NOT NULL,
    inspection_Report_id integer  NOT NULL,
    inspectorRating int  NOT NULL,
    inspectorNotes varchar2(500)  NOT NULL,
    maintenanceStatus varchar2(50)  NOT NULL,
    CONSTRAINT Checklist_Item_Response_pk PRIMARY KEY (id)
) ;

-- Table: Inspection_Report
CREATE TABLE Inspection_Report (
    id integer  NOT NULL,
    scheduled_Inspection_id integer  NOT NULL,
    reportDate timestamp  DEFAULT current_timestamp NOT NULL,
    overallConditionStatus varchar2(50)  NOT NULL,
    summary varchar2(1000)  NULL,
    CONSTRAINT Inspection_Report_pk PRIMARY KEY (id)
) ;

-- Table: Inspection_Type
CREATE TABLE Inspection_Type (
    id integer  NOT NULL,
    typeName varchar2(100)  NOT NULL,
    description varchar2(500)  NULL,
    CONSTRAINT AK_1 UNIQUE (typeName),
    CONSTRAINT Inspection_Type_pk PRIMARY KEY (id)
) ;

-- Table: Inspection_Type_Checklist
CREATE TABLE Inspection_Type_Checklist (
    Inspection_Type_id integer  NOT NULL,
    Checklist_Item_id integer  NOT NULL,
    CONSTRAINT Inspection_Type_Checklist_pk PRIMARY KEY (Inspection_Type_id,Checklist_Item_id)
) ;

-- Table: Inspector
CREATE TABLE Inspector (
    id integer  NOT NULL,
    firstName varchar2(50)  NOT NULL,
    lastName varchar2(50)  NOT NULL,
    specialty varchar2(100)  NOT NULL,
    CONSTRAINT Inspector_pk PRIMARY KEY (id)
) ;

-- Table: Maintenance_Request
CREATE TABLE Maintenance_Request (
    id integer  NOT NULL,
    Unit_id integer  NOT NULL,
    Inspection_Report_id integer  NOT NULL,
    Tenant_id integer  NOT NULL,
    dateSubmitted timestamp  DEFAULT current_timestamp NOT NULL,
    description varchar2(1000)  NOT NULL,
    Priority varchar2(50)  NOT NULL,
    Status varchar2(50)  NOT NULL,
    CONSTRAINT Maintenance_Request_pk PRIMARY KEY (id)
) ;

-- Table: Photo_Document
CREATE TABLE Photo_Document (
    id integer  NOT NULL,
    Checklist_Item_Response_id integer  NOT NULL,
    filePath varchar2(255)  NOT NULL,
    description varchar2(255)  NULL,
    CONSTRAINT Photo_Document_pk PRIMARY KEY (id)
) ;

-- Table: Property
CREATE TABLE Property (
    id integer  NOT NULL,
    addressId integer  NOT NULL,
    type varchar2(50)  NOT NULL,
    yearBuilt integer  NOT NULL,
    CONSTRAINT Property_pk PRIMARY KEY (id)
) ;

-- Table: Repair_Vendor
CREATE TABLE Repair_Vendor (
    id integer  NOT NULL,
    companyName varchar2(100)  NOT NULL,
    contactPhone varchar2(20)  NOT NULL,
    specialty varchar2(100)  NOT NULL,
    CONSTRAINT Repair_Vendor_pk PRIMARY KEY (id)
) ;

-- Table: Request_Vendor_Assignment
CREATE TABLE Request_Vendor_Assignment (
    Maintenance_Request_id integer  NOT NULL,
    Repair_Vendor_id integer  NOT NULL,
    dateAssigned date  NOT NULL,
    estimatedCost number(10,2)  NOT NULL,
    CONSTRAINT Request_Vendor_Assignment_pk PRIMARY KEY (Maintenance_Request_id,Repair_Vendor_id)
) ;

-- Table: Scheduled_Inspection
CREATE TABLE Scheduled_Inspection (
    id integer  NOT NULL,
    Unit_id integer  NOT NULL,
    Tenant_id integer  NOT NULL,
    Inspector_id integer  NOT NULL,
    Inspection_Type_id integer  NOT NULL,
    scheduledDate date  NOT NULL,
    sheduledTime timestamp  NULL,
    status varchar2(50)  NOT NULL,
    CONSTRAINT Scheduled_Inspection_pk PRIMARY KEY (id)
) ;

-- Table: Tenant
CREATE TABLE Tenant (
    id integer  NOT NULL,
    firstName varchar2(50)  NOT NULL,
    lastName varchar2(50)  NOT NULL,
    phoneContact varchar2(20)  NOT NULL,
    emailContact varchar2(100)  NOT NULL,
    CONSTRAINT AK_0 UNIQUE (emailContact),
    CONSTRAINT Tenant_pk PRIMARY KEY (id)
) ;

-- Table: Unit
CREATE TABLE Unit (
    id integer  NOT NULL,
    unitNumber varchar2(20)  NOT NULL,
    Property_id integer  NOT NULL,
    bedroom integer  NOT NULL,
    bathroom integer  NOT NULL,
    status varchar2(50)  NULL,
    CONSTRAINT Unit_pk PRIMARY KEY (id)
) ;

-- foreign keys
-- Reference: Checklist_Item (table: Checklist_Item_Response)
ALTER TABLE Checklist_Item_Response ADD CONSTRAINT Checklist_Item
    FOREIGN KEY (checklist_Item_id)
    REFERENCES Checklist_Item (id);

-- Reference: Checklist_Item_Response (table: Checklist_Item_Response)
ALTER TABLE Checklist_Item_Response ADD CONSTRAINT Checklist_Item_Response
    FOREIGN KEY (inspection_Report_id)
    REFERENCES Inspection_Report (id);

-- Reference: Inspection_Report (table: Inspection_Report)
ALTER TABLE Inspection_Report ADD CONSTRAINT Inspection_Report
    FOREIGN KEY (scheduled_Inspection_id)
    REFERENCES Scheduled_Inspection (id);

-- Reference: Inspection_Type (table: Inspection_Type_Checklist)
ALTER TABLE Inspection_Type_Checklist ADD CONSTRAINT Inspection_Type
    FOREIGN KEY (Checklist_Item_id)
    REFERENCES Checklist_Item (id);

-- Reference: Inspection_Type_Checklist (table: Inspection_Type_Checklist)
ALTER TABLE Inspection_Type_Checklist ADD CONSTRAINT Inspection_Type_Checklist
    FOREIGN KEY (Inspection_Type_id)
    REFERENCES Inspection_Type (id);

-- Reference: Maintenance_Request (table: Maintenance_Request)
ALTER TABLE Maintenance_Request ADD CONSTRAINT Maintenance_Request
    FOREIGN KEY (Inspection_Report_id)
    REFERENCES Inspection_Report (id);

-- Reference: Maintenance_Request_Tenant (table: Maintenance_Request)
ALTER TABLE Maintenance_Request ADD CONSTRAINT Maintenance_Request_Tenant
    FOREIGN KEY (Tenant_id)
    REFERENCES Tenant (id);

-- Reference: Maintenance_Request_Unit (table: Maintenance_Request)
ALTER TABLE Maintenance_Request ADD CONSTRAINT Maintenance_Request_Unit
    FOREIGN KEY (Unit_id)
    REFERENCES Unit (id);

-- Reference: Photo_Document (table: Photo_Document)
ALTER TABLE Photo_Document ADD CONSTRAINT Photo_Document
    FOREIGN KEY (Checklist_Item_Response_id)
    REFERENCES Checklist_Item_Response (id);

-- Reference: Property_Address (table: Property)
ALTER TABLE Property ADD CONSTRAINT Property_Address
    FOREIGN KEY (addressId)
    REFERENCES Address (id);

-- Reference: Request_Vendor (table: Request_Vendor_Assignment)
ALTER TABLE Request_Vendor_Assignment ADD CONSTRAINT Request_Vendor
    FOREIGN KEY (Repair_Vendor_id)
    REFERENCES Repair_Vendor (id);

-- Reference: Request_Vendor_ (table: Request_Vendor_Assignment)
ALTER TABLE Request_Vendor_Assignment ADD CONSTRAINT Request_Vendor_
    FOREIGN KEY (Maintenance_Request_id)
    REFERENCES Maintenance_Request (id);

-- Reference: Scheduled_Inspection_ (table: Scheduled_Inspection)
ALTER TABLE Scheduled_Inspection ADD CONSTRAINT Scheduled_Inspection_
    FOREIGN KEY (Inspection_Type_id)
    REFERENCES Inspection_Type (id);

-- Reference: Scheduled_Inspection_Inspector (table: Scheduled_Inspection)
ALTER TABLE Scheduled_Inspection ADD CONSTRAINT Scheduled_Inspection_Inspector
    FOREIGN KEY (Inspector_id)
    REFERENCES Inspector (id);

-- Reference: Scheduled_Inspection_Tenant (table: Scheduled_Inspection)
ALTER TABLE Scheduled_Inspection ADD CONSTRAINT Scheduled_Inspection_Tenant
    FOREIGN KEY (Tenant_id)
    REFERENCES Tenant (id);

-- Reference: Scheduled_Inspection_Unit (table: Scheduled_Inspection)
ALTER TABLE Scheduled_Inspection ADD CONSTRAINT Scheduled_Inspection_Unit
    FOREIGN KEY (Unit_id)
    REFERENCES Unit (id);

-- Reference: Unit_Property (table: Unit)
ALTER TABLE Unit ADD CONSTRAINT Unit_Property
    FOREIGN KEY (Property_id)
    REFERENCES Property (id);

-- End of file.

