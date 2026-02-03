-- Ensure the schema exists
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'S32802')
    EXEC('CREATE SCHEMA S32802');
GO

-- 1. DROP CONSTRAINTS AND TABLES (Must drop foreign keys first, then tables)

-- Drop Foreign Keys
ALTER TABLE S32802.Checklist_Item_Response DROP CONSTRAINT IF EXISTS Checklist_Item;
ALTER TABLE S32802.Checklist_Item_Response DROP CONSTRAINT IF EXISTS Checklist_Item_Response;
ALTER TABLE S32802.Inspection_Report DROP CONSTRAINT IF EXISTS Inspection_Report;
ALTER TABLE S32802.Inspection_Type_Checklist DROP CONSTRAINT IF EXISTS Inspection_Type;
ALTER TABLE S32802.Inspection_Type_Checklist DROP CONSTRAINT IF EXISTS Inspection_Type_Checklist;
ALTER TABLE S32802.Maintenance_Request DROP CONSTRAINT IF EXISTS Maintenance_Request;
ALTER TABLE S32802.Maintenance_Request DROP CONSTRAINT IF EXISTS Maintenance_Request_Tenant;
ALTER TABLE S32802.Maintenance_Request DROP CONSTRAINT IF EXISTS Maintenance_Request_Unit;
ALTER TABLE S32802.Photo_Document DROP CONSTRAINT IF EXISTS Photo_Document;
ALTER TABLE S32802.Property DROP CONSTRAINT IF EXISTS Property_Address;
ALTER TABLE S32802.Request_Vendor_Assignment DROP CONSTRAINT IF EXISTS Request_Vendor;
ALTER TABLE S32802.Request_Vendor_Assignment DROP CONSTRAINT IF EXISTS Request_Vendor_;
ALTER TABLE S32802.Scheduled_Inspection DROP CONSTRAINT IF EXISTS Scheduled_Inspection_;
ALTER TABLE S32802.Scheduled_Inspection DROP CONSTRAINT IF EXISTS Scheduled_Inspection_Inspector;
ALTER TABLE S32802.Scheduled_Inspection DROP CONSTRAINT IF EXISTS Scheduled_Inspection_Tenant;
ALTER TABLE S32802.Scheduled_Inspection DROP CONSTRAINT IF EXISTS Scheduled_Inspection_Unit;
ALTER TABLE S32802.Unit DROP CONSTRAINT IF EXISTS Unit_Property;
GO

-- Drop Tables
DROP TABLE IF EXISTS S32802.Address;
DROP TABLE IF EXISTS S32802.Checklist_Item;
DROP TABLE IF EXISTS S32802.Checklist_Item_Response;
DROP TABLE IF EXISTS S32802.Inspection_Report;
DROP TABLE IF EXISTS S32802.Inspection_Type;
DROP TABLE IF EXISTS S32802.Inspection_Type_Checklist;
DROP TABLE IF EXISTS S32802.Inspector;
DROP TABLE IF EXISTS S32802.Maintenance_Request;
DROP TABLE IF EXISTS S32802.Photo_Document;
DROP TABLE IF EXISTS S32802.Property;
DROP TABLE IF EXISTS S32802.Repair_Vendor;
DROP TABLE IF EXISTS S32802.Request_Vendor_Assignment;
DROP TABLE IF EXISTS S32802.Scheduled_Inspection;
DROP TABLE IF EXISTS S32802.Tenant;
DROP TABLE IF EXISTS S32802.Unit;
GO

-- 2. CREATE TABLES

-- Table: Address
CREATE TABLE S32802.Address (
                                id INT NOT NULL,
                                address VARCHAR(255) NOT NULL,
                                city VARCHAR(100) NOT NULL,
                                zipCode CHAR(6) NOT NULL,
                                CONSTRAINT Address_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Checklist_Item
CREATE TABLE S32802.Checklist_Item (
                                       id INT NOT NULL,
                                       itemText VARCHAR(255) NOT NULL,
                                       ratingScale VARCHAR(50) NULL,
                                       CONSTRAINT Checklist_Item_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Checklist_Item_Response
CREATE TABLE S32802.Checklist_Item_Response (
                                                id INT NOT NULL,
                                                checklist_Item_id INT NOT NULL,
                                                inspection_Report_id INT NOT NULL,
                                                inspectorRating INT NOT NULL,
                                                inspectorNotes VARCHAR(500) NOT NULL,
                                                maintenanceStatus VARCHAR(50) NOT NULL,
                                                CONSTRAINT Checklist_Item_Response_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Inspection_Report
CREATE TABLE S32802.Inspection_Report (
                                          id INT NOT NULL,
                                          scheduled_Inspection_id INT NOT NULL,
                                          reportDate DATETIME DEFAULT GETDATE() NOT NULL,
                                          overallConditionStatus VARCHAR(50) NOT NULL,
                                          summary VARCHAR(1000) NULL,
                                          CONSTRAINT Inspection_Report_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Inspection_Type
CREATE TABLE S32802.Inspection_Type (
                                        id INT NOT NULL,
                                        typeName VARCHAR(100) NOT NULL,
                                        description VARCHAR(500) NULL,
                                        CONSTRAINT AK_1 UNIQUE NONCLUSTERED (typeName),
                                        CONSTRAINT Inspection_Type_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Inspection_Type_Checklist
CREATE TABLE S32802.Inspection_Type_Checklist (
                                                  Inspection_Type_id INT NOT NULL,
                                                  Checklist_Item_id INT NOT NULL,
                                                  CONSTRAINT Inspection_Type_Checklist_pk PRIMARY KEY CLUSTERED (Inspection_Type_id, Checklist_Item_id)
);
GO

-- Table: Inspector
CREATE TABLE S32802.Inspector (
                                  id INT NOT NULL,
                                  firstName VARCHAR(50) NOT NULL,
                                  lastName VARCHAR(50) NOT NULL,
                                  specialty VARCHAR(100) NOT NULL,
                                  CONSTRAINT Inspector_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Maintenance_Request
CREATE TABLE S32802.Maintenance_Request (
                                            id INT NOT NULL,
                                            Unit_id INT NOT NULL,
                                            Inspection_Report_id INT NOT NULL,
                                            Tenant_id INT NOT NULL,
                                            dateSubmitted DATETIME DEFAULT GETDATE() NOT NULL,
                                            description VARCHAR(1000) NOT NULL,
                                            Priority VARCHAR(50) NOT NULL,
                                            Status VARCHAR(50) NOT NULL,
                                            CONSTRAINT Maintenance_Request_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Photo_Document
CREATE TABLE S32802.Photo_Document (
                                       id INT NOT NULL,
                                       Checklist_Item_Response_id INT NOT NULL,
                                       filePath VARCHAR(255) NOT NULL,
                                       description VARCHAR(255) NULL,
                                       CONSTRAINT Photo_Document_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Property
CREATE TABLE S32802.Property (
                                 id INT NOT NULL,
                                 addressId INT NOT NULL,
                                 type VARCHAR(50) NOT NULL,
                                 yearBuilt INT NOT NULL,
                                 CONSTRAINT Property_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Repair_Vendor
CREATE TABLE S32802.Repair_Vendor (
                                      id INT NOT NULL,
                                      companyName VARCHAR(100) NOT NULL,
                                      contactPhone VARCHAR(20) NOT NULL,
                                      specialty VARCHAR(100) NOT NULL,
                                      CONSTRAINT Repair_Vendor_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Request_Vendor_Assignment
CREATE TABLE S32802.Request_Vendor_Assignment (
                                                  Maintenance_Request_id INT NOT NULL,
                                                  Repair_Vendor_id INT NOT NULL,
                                                  dateAssigned DATE NOT NULL,
                                                  estimatedCost DECIMAL(10,2) NOT NULL,
                                                  CONSTRAINT Request_Vendor_Assignment_pk PRIMARY KEY CLUSTERED (Maintenance_Request_id, Repair_Vendor_id)
);
GO

-- Table: Scheduled_Inspection
CREATE TABLE S32802.Scheduled_Inspection (
                                             id INT NOT NULL,
                                             Unit_id INT NOT NULL,
                                             Tenant_id INT NOT NULL,
                                             Inspector_id INT NOT NULL,
                                             Inspection_Type_id INT NOT NULL,
                                             scheduledDate DATE NOT NULL,
                                             sheduledTime DATETIME NULL,
                                             status VARCHAR(50) NOT NULL,
                                             CONSTRAINT Scheduled_Inspection_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Tenant
CREATE TABLE S32802.Tenant (
                               id INT NOT NULL,
                               firstName VARCHAR(50) NOT NULL,
                               lastName VARCHAR(50) NOT NULL,
                               phoneContact VARCHAR(20) NOT NULL,
                               emailContact VARCHAR(100) NOT NULL,
                               CONSTRAINT AK_0 UNIQUE NONCLUSTERED (emailContact),
                               CONSTRAINT Tenant_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- Table: Unit
CREATE TABLE S32802.Unit (
                             id INT NOT NULL,
                             unitNumber VARCHAR(20) NOT NULL,
                             Property_id INT NOT NULL,
                             bedroom INT NOT NULL,
                             bathroom INT NOT NULL,
                             status VARCHAR(50) NULL,
                             CONSTRAINT Unit_pk PRIMARY KEY CLUSTERED (id)
);
GO

-- ====================================================================
-- T-SQL DDL SCRIPT: FOREIGN KEY CREATION ONLY (FINAL ATTEMPT)
-- TARGET: MS SQL SERVER (Schema: S32802)
-- NOTE: Assuming all tables were successfully created in the prior step.
-- ====================================================================

-- Dropping any previously created foreign key constraints (if they failed to drop earlier)
ALTER TABLE S32802.Checklist_Item_Response DROP CONSTRAINT IF EXISTS Checklist_Item;
ALTER TABLE S32802.Checklist_Item_Response DROP CONSTRAINT IF EXISTS Checklist_Item_Response;
ALTER TABLE S32802.Inspection_Report DROP CONSTRAINT IF EXISTS Inspection_Report;
ALTER TABLE S32802.Inspection_Type_Checklist DROP CONSTRAINT IF EXISTS Inspection_Type;
ALTER TABLE S32802.Inspection_Type_Checklist DROP CONSTRAINT IF EXISTS Inspection_Type_Checklist;
ALTER TABLE S32802.Maintenance_Request DROP CONSTRAINT IF EXISTS Maintenance_Request;
ALTER TABLE S32802.Maintenance_Request DROP CONSTRAINT IF EXISTS Maintenance_Request_Tenant;
ALTER TABLE S32802.Maintenance_Request DROP CONSTRAINT IF EXISTS Maintenance_Request_Unit;
ALTER TABLE S32802.Photo_Document DROP CONSTRAINT IF EXISTS Photo_Document;
ALTER TABLE S32802.Property DROP CONSTRAINT IF EXISTS Property_Address;
ALTER TABLE S32802.Request_Vendor_Assignment DROP CONSTRAINT IF EXISTS Request_Vendor;
ALTER TABLE S32802.Request_Vendor_Assignment DROP CONSTRAINT IF EXISTS Request_Vendor_;
ALTER TABLE S32802.Scheduled_Inspection DROP CONSTRAINT IF EXISTS Scheduled_Inspection_;
ALTER TABLE S32802.Scheduled_Inspection DROP CONSTRAINT IF EXISTS Scheduled_Inspection_Inspector;
ALTER TABLE S32802.Scheduled_Inspection DROP CONSTRAINT IF EXISTS Scheduled_Inspection_Tenant;
ALTER TABLE S32802.Scheduled_Inspection DROP CONSTRAINT IF EXISTS Scheduled_Inspection_Unit;
ALTER TABLE S32802.Unit DROP CONSTRAINT IF EXISTS Unit_Property;
GO

-- 3. CREATE FOREIGN KEYS (Using FK_TableName_ReferencedTable convention)

ALTER TABLE S32802.Checklist_Item_Response ADD CONSTRAINT FK_CIR_CI
    FOREIGN KEY (checklist_Item_id)
        REFERENCES S32802.Checklist_Item (id);
GO

ALTER TABLE S32802.Checklist_Item_Response ADD CONSTRAINT FK_CIR_IR
    FOREIGN KEY (inspection_Report_id)
        REFERENCES S32802.Inspection_Report (id);
GO

ALTER TABLE S32802.Inspection_Report ADD CONSTRAINT FK_IR_SI
    FOREIGN KEY (scheduled_Inspection_id)
        REFERENCES S32802.Scheduled_Inspection (id);
GO

ALTER TABLE S32802.Inspection_Type_Checklist ADD CONSTRAINT FK_ITC_CI
    FOREIGN KEY (Checklist_Item_id)
        REFERENCES S32802.Checklist_Item (id);
GO

ALTER TABLE S32802.Inspection_Type_Checklist ADD CONSTRAINT FK_ITC_IT
    FOREIGN KEY (Inspection_Type_id)
        REFERENCES S32802.Inspection_Type (id);
GO

ALTER TABLE S32802.Maintenance_Request ADD CONSTRAINT FK_MR_IR
    FOREIGN KEY (Inspection_Report_id)
        REFERENCES S32802.Inspection_Report (id);
GO

ALTER TABLE S32802.Maintenance_Request ADD CONSTRAINT FK_MR_T
    FOREIGN KEY (Tenant_id)
        REFERENCES S32802.Tenant (id);
GO

ALTER TABLE S32802.Maintenance_Request ADD CONSTRAINT FK_MR_U
    FOREIGN KEY (Unit_id)
        REFERENCES S32802.Unit (id);
GO

ALTER TABLE S32802.Photo_Document ADD CONSTRAINT FK_PD_CIR
    FOREIGN KEY (Checklist_Item_Response_id)
        REFERENCES S32802.Checklist_Item_Response (id);
GO

ALTER TABLE S32802.Property ADD CONSTRAINT FK_P_A
    FOREIGN KEY (addressId)
        REFERENCES S32802.Address (id);
GO

ALTER TABLE S32802.Request_Vendor_Assignment ADD CONSTRAINT FK_RVA_RV
    FOREIGN KEY (Repair_Vendor_id)
        REFERENCES S32802.Repair_Vendor (id);
GO

ALTER TABLE S32802.Request_Vendor_Assignment ADD CONSTRAINT FK_RVA_MR
    FOREIGN KEY (Maintenance_Request_id)
        REFERENCES S32802.Maintenance_Request (id);
GO

ALTER TABLE S32802.Scheduled_Inspection ADD CONSTRAINT FK_SI_IT
    FOREIGN KEY (Inspection_Type_id)
        REFERENCES S32802.Inspection_Type (id);
GO

ALTER TABLE S32802.Scheduled_Inspection ADD CONSTRAINT FK_SI_I
    FOREIGN KEY (Inspector_id)
        REFERENCES S32802.Inspector (id);
GO

ALTER TABLE S32802.Scheduled_Inspection ADD CONSTRAINT FK_SI_T
    FOREIGN KEY (Tenant_id)
        REFERENCES S32802.Tenant (id);
GO

ALTER TABLE S32802.Scheduled_Inspection ADD CONSTRAINT FK_SI_U
    FOREIGN KEY (Unit_id)
        REFERENCES S32802.Unit (id);
GO

ALTER TABLE S32802.Unit ADD CONSTRAINT FK_U_P
    FOREIGN KEY (Property_id)
        REFERENCES S32802.Property (id);
GO

-- End of T-SQL DDL.