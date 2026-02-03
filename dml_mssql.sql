-- ====================================================================
-- T-SQL DML Script: INSERT Statements (10 Records Each)
-- TARGET: MS SQL SERVER (Schema: S32802)
-- FIX: Removed Oracle DATE/TIMESTAMP keywords and used standard T-SQL syntax.
-- ====================================================================

-- 1. ADDRESS (No dependencies)
INSERT INTO S32802.Address (id, address, city, zipCode) VALUES (1, '123 Main St', 'Anytown', '100001');
INSERT INTO S32802.Address (id, address, city, zipCode) VALUES (2, '45 Oak Ave', 'Anytown', '100001');
INSERT INTO S32802.Address (id, address, city, zipCode) VALUES (3, '78 Elm Blvd', 'Metropolis', '200002');
INSERT INTO S32802.Address (id, address, city, zipCode) VALUES (4, '10 Pine Ln', 'Metropolis', '200002');
INSERT INTO S32802.Address (id, address, city, zipCode) VALUES (5, '22 Cedar Dr', 'Springfield', '300003');
INSERT INTO S32802.Address (id, address, city, zipCode) VALUES (6, '33 Birch Rd', 'Springfield', '300003');
INSERT INTO S32802.Address (id, address, city, zipCode) VALUES (7, '55 Maple Pk', 'Riverside', '400004');
INSERT INTO S32802.Address (id, address, city, zipCode) VALUES (8, '66 Willow Wy', 'Riverside', '400004');
INSERT INTO S32802.Address (id, address, city, zipCode) VALUES (9, '77 Poplar Ct', 'Capital City', '500005');
INSERT INTO S32802.Address (id, address, city, zipCode) VALUES (10, '88 Aspen Cir', 'Capital City', '500005');
GO

-- 2. PROPERTY (Depends on Address)
INSERT INTO S32802.Property (id, addressId, type, yearBuilt) VALUES (1, 1, 'Single-Family', 1995);
INSERT INTO S32802.Property (id, addressId, type, yearBuilt) VALUES (2, 2, 'Condo', 2010);
INSERT INTO S32802.Property (id, addressId, type, yearBuilt) VALUES (3, 3, 'Apartment Complex', 2018);
INSERT INTO S32802.Property (id, addressId, type, yearBuilt) VALUES (4, 4, 'Townhouse', 2005);
INSERT INTO S32802.Property (id, addressId, type, yearBuilt) VALUES (5, 5, 'Single-Family', 1980);
INSERT INTO S32802.Property (id, addressId, type, yearBuilt) VALUES (6, 6, 'Condo', 2015);
INSERT INTO S32802.Property (id, addressId, type, yearBuilt) VALUES (7, 7, 'Apartment Complex', 2020);
INSERT INTO S32802.Property (id, addressId, type, yearBuilt) VALUES (8, 8, 'Townhouse', 2008);
INSERT INTO S32802.Property (id, addressId, type, yearBuilt) VALUES (9, 9, 'Single-Family', 1970);
INSERT INTO S32802.Property (id, addressId, type, yearBuilt) VALUES (10, 10, 'Condo', 2012);
GO

-- 3. UNIT (Depends on Property)
INSERT INTO S32802.Unit (id, unitNumber, Property_id, bedroom, bathroom, status) VALUES (1, 'A1', 1, 3, 2, 'Occupied');
INSERT INTO S32802.Unit (id, unitNumber, Property_id, bedroom, bathroom, status) VALUES (2, 'B2', 2, 2, 2, 'Occupied');
INSERT INTO S32802.Unit (id, unitNumber, Property_id, bedroom, bathroom, status) VALUES (3, '101', 3, 1, 1, 'Occupied');
INSERT INTO S32802.Unit (id, unitNumber, Property_id, bedroom, bathroom, status) VALUES (4, '102', 3, 2, 1, 'Vacant');
INSERT INTO S32802.Unit (id, unitNumber, Property_id, bedroom, bathroom, status) VALUES (5, 'T1', 4, 3, 3, 'Occupied');
INSERT INTO S32802.Unit (id, unitNumber, Property_id, bedroom, bathroom, status) VALUES (6, '2A', 5, 4, 2, 'Occupied');
INSERT INTO S32802.Unit (id, unitNumber, Property_id, bedroom, bathroom, status) VALUES (7, '3B', 6, 1, 1, 'Vacant');
INSERT INTO S32802.Unit (id, unitNumber, Property_id, bedroom, bathroom, status) VALUES (8, '405', 7, 2, 2, 'Occupied');
INSERT INTO S32802.Unit (id, unitNumber, Property_id, bedroom, bathroom, status) VALUES (9, '406', 7, 3, 2, 'Occupied');
INSERT INTO S32802.Unit (id, unitNumber, Property_id, bedroom, bathroom, status) VALUES (10, 'T2', 8, 4, 3, 'Occupied');
GO

-- 4. TENANT
INSERT INTO S32802.Tenant (id, firstName, lastName, phoneContact, emailContact) VALUES (1, 'Alice', 'Smith', '555-1001', 'alice.s@example.com');
INSERT INTO S32802.Tenant (id, firstName, lastName, phoneContact, emailContact) VALUES (2, 'Bob', 'Johnson', '555-1002', 'bob.j@example.com');
INSERT INTO S32802.Tenant (id, firstName, lastName, phoneContact, emailContact) VALUES (3, 'Charlie', 'Brown', '555-1003', 'charlie.b@example.com');
INSERT INTO S32802.Tenant (id, firstName, lastName, phoneContact, emailContact) VALUES (4, 'Diana', 'Prince', '555-1004', 'diana.p@example.com');
INSERT INTO S32802.Tenant (id, firstName, lastName, phoneContact, emailContact) VALUES (5, 'Ethan', 'Hunt', '555-1005', 'ethan.h@example.com');
INSERT INTO S32802.Tenant (id, firstName, lastName, phoneContact, emailContact) VALUES (6, 'Fiona', 'Glenanne', '555-1006', 'fiona.g@example.com');
INSERT INTO S32802.Tenant (id, firstName, lastName, phoneContact, emailContact) VALUES (7, 'George', 'Michael', '555-1007', 'george.m@example.com');
INSERT INTO S32802.Tenant (id, firstName, lastName, phoneContact, emailContact) VALUES (8, 'Hannah', 'Montana', '555-1008', 'hannah.m@example.com');
INSERT INTO S32802.Tenant (id, firstName, lastName, phoneContact, emailContact) VALUES (9, 'Ian', 'Curtis', '555-1009', 'ian.c@example.com');
INSERT INTO S32802.Tenant (id, firstName, lastName, phoneContact, emailContact) VALUES (10, 'Jasmine', 'Lee', '555-1010', 'jasmine.l@example.com');
GO

-- 5. INSPECTOR
INSERT INTO S32802.Inspector (id, firstName, lastName, specialty) VALUES (1, 'Sam', 'Spade', 'General Inspection');
INSERT INTO S32802.Inspector (id, firstName, lastName, specialty) VALUES (2, 'Jessica', 'Fletcher', 'Safety and Codes');
INSERT INTO S32802.Inspector (id, firstName, lastName, specialty) VALUES (3, 'Sherlock', 'Holmes', 'Detailed Assessment');
INSERT INTO S32802.Inspector (id, firstName, lastName, specialty) VALUES (4, 'Nancy', 'Drew', 'Move-In Specialist');
INSERT INTO S32802.Inspector (id, firstName, lastName, specialty) VALUES (5, 'Harry', 'Potter', 'HVAC/Plumbing');
INSERT INTO S32802.Inspector (id, firstName, lastName, specialty) VALUES (6, 'Hermione', 'Granger', 'Electrical Systems');
INSERT INTO S32802.Inspector (id, firstName, lastName, specialty) VALUES (7, 'Ron', 'Weasley', 'General Inspection');
INSERT INTO S32802.Inspector (id, firstName, lastName, specialty) VALUES (8, 'Luna', 'Lovegood', 'Safety and Codes');
INSERT INTO S32802.Inspector (id, firstName, lastName, specialty) VALUES (9, 'Severus', 'Snape', 'Detailed Assessment');
INSERT INTO S32802.Inspector (id, firstName, lastName, specialty) VALUES (10, 'Albus', 'Dumbledore', 'Move-Out Specialist');
GO

-- 6. INSPECTION_TYPE
INSERT INTO S32802.Inspection_Type (id, typeName, description) VALUES (1, 'Move-In', 'Inspection done before tenant takes occupancy.');
INSERT INTO S32802.Inspection_Type (id, typeName, description) VALUES (2, 'Quarterly', 'Routine inspection every three months.');
INSERT INTO S32802.Inspection_Type (id, typeName, description) VALUES (3, 'Move-Out', 'Final inspection after tenant vacates.');
INSERT INTO S32802.Inspection_Type (id, typeName, description) VALUES (4, 'Annual', 'Comprehensive yearly review.');
INSERT INTO S32802.Inspection_Type (id, typeName, description) VALUES (5, 'Emergency', 'Inspection for urgent issues.');
INSERT INTO S32802.Inspection_Type (id, typeName, description) VALUES (6, 'Mid-Lease', 'Check-up halfway through a lease term.');
INSERT INTO S32802.Inspection_Type (id, typeName, description) VALUES (7, 'Pre-Lease', 'Inspection before listing unit.');
INSERT INTO S32802.Inspection_Type (id, typeName, description) VALUES (8, 'Post-Repair', 'Follow-up after major maintenance.');
INSERT INTO S32802.Inspection_Type (id, typeName, description) VALUES (9, 'Safety Check', 'Focus on fire/safety equipment.');
INSERT INTO S32802.Inspection_Type (id, typeName, description) VALUES (10, 'Pest Control', 'Specific inspection for pest activity.');
GO

-- 7. CHECKLIST_ITEM
INSERT INTO S32802.Checklist_Item (id, itemText, ratingScale) VALUES (1, 'Smoke Detector Functionality', 'Pass/Fail');
INSERT INTO S32802.Checklist_Item (id, itemText, ratingScale) VALUES (2, 'Wall Condition (Scratches/Holes)', '1-5');
INSERT INTO S32802.Checklist_Item (id, itemText, ratingScale) VALUES (3, 'Carpet Cleanliness', '1-5');
INSERT INTO S32802.Checklist_Item (id, itemText, ratingScale) VALUES (4, 'Window Seals/Integrity', '1-5');
INSERT INTO S32802.Checklist_Item (id, itemText, ratingScale) VALUES (5, 'Appliance Functionality', 'Pass/Fail');
INSERT INTO S32802.Checklist_Item (id, itemText, ratingScale) VALUES (6, 'Toilet Flushing/Sealing', 'Pass/Fail');
INSERT INTO S32802.Checklist_Item (id, itemText, ratingScale) VALUES (7, 'Door Lock Security', '1-5');
INSERT INTO S32802.Checklist_Item (id, itemText, ratingScale) VALUES (8, 'Light Fixture Working', 'Pass/Fail');
INSERT INTO S32802.Checklist_Item (id, itemText, ratingScale) VALUES (9, 'Grout/Tile Condition', '1-5');
INSERT INTO S32802.Checklist_Item (id, itemText, ratingScale) VALUES (10, 'Yard/Balcony Condition', '1-5');
GO

-- 8. INSPECTION_TYPE_CHECKLIST (Mapping)
INSERT INTO S32802.Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) VALUES (1, 1);
INSERT INTO S32802.Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) VALUES (1, 2);
INSERT INTO S32802.Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) VALUES (1, 3);
INSERT INTO S32802.Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) VALUES (2, 1);
INSERT INTO S32802.Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) VALUES (2, 5);
INSERT INTO S32802.Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) VALUES (3, 1);
INSERT INTO S32802.Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) VALUES (3, 2);
INSERT INTO S32802.Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) VALUES (3, 3);
INSERT INTO S32802.Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) VALUES (4, 4);
INSERT INTO S32802.Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) VALUES (5, 6);
GO

-- 9. SCHEDULED_INSPECTION (Date format corrected)
INSERT INTO S32802.Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) VALUES (1, 1, 1, 1, 1, '2025-10-01', '2025-10-01 10:00:00', 'Completed');
INSERT INTO S32802.Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) VALUES (2, 2, 2, 2, 2, '2025-11-05', '2025-11-05 14:00:00', 'Completed');
INSERT INTO S32802.Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) VALUES (3, 3, 3, 3, 2, '2025-11-05', '2025-11-05 10:00:00', 'Completed');
INSERT INTO S32802.Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) VALUES (4, 5, 5, 4, 1, '2025-10-15', '2025-10-15 11:30:00', 'Completed');
INSERT INTO S32802.Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) VALUES (5, 6, 6, 5, 3, '2025-12-10', '2025-12-10 09:00:00', 'Completed');
INSERT INTO S32802.Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) VALUES (6, 8, 8, 1, 4, '2026-01-20', '2026-01-20 13:00:00', 'Scheduled');
INSERT INTO S32802.Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) VALUES (7, 9, 9, 2, 5, '2025-12-15', '2025-12-15 15:00:00', 'Completed');
INSERT INTO S32802.Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) VALUES (8, 10, 10, 3, 6, '2026-02-01', '2026-02-01 11:00:00', 'Canceled');
INSERT INTO S32802.Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) VALUES (9, 3, 3, 4, 2, '2026-02-15', '2026-02-15 10:00:00', 'Scheduled');
INSERT INTO S32802.Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) VALUES (10, 1, 1, 5, 4, '2026-03-01', '2026-03-01 14:00:00', 'Scheduled');
GO

-- 10. INSPECTION_REPORT
INSERT INTO S32802.Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) VALUES (1, 1, '2025-10-01 12:00:00', 'Good', 'Initial inspection complete, unit in excellent shape.');
INSERT INTO S32802.Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) VALUES (2, 2, '2025-11-05 16:00:00', 'Satisfactory', 'Minor wall scuffing noted, but overall condition is acceptable.');
INSERT INTO S32802.Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) VALUES (3, 3, '2025-11-05 12:00:00', 'Needs Maintenance', 'Smoke detector battery dead and toilet is running constantly.');
INSERT INTO S32802.Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) VALUES (4, 4, '2025-10-15 13:30:00', 'Excellent', 'All systems checked out perfectly for move-in.');
INSERT INTO S32802.Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) VALUES (5, 7, '2025-12-15 16:00:00', 'Urgent Attention', 'Reported leak in the kitchen sink. Requires immediate plumbing vendor.');
INSERT INTO S32802.Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) VALUES (6, 1, '2025-12-15 12:00:00', 'Good', 'Second inspection on Unit 1. No new issues.');
INSERT INTO S32802.Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) VALUES (7, 2, '2025-12-15 16:00:00', 'Satisfactory', 'Quarterly check-up, minor wear and tear.');
INSERT INTO S32802.Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) VALUES (8, 3, '2025-12-15 12:00:00', 'Needs Maintenance', 'Follow-up on previous items still pending.');
INSERT INTO S32802.Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) VALUES (9, 4, '2025-12-15 13:30:00', 'Excellent', 'Final check for move-in, perfect score.');
INSERT INTO S32802.Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) VALUES (10, 7, '2025-12-16 10:00:00', 'Urgent Attention', 'Resolved leak confirmed. Second issue found.');
GO

-- 11. CHECKLIST_ITEM_RESPONSE
INSERT INTO S32802.Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) VALUES (1, 1, 1, 5, 'Battery is new and alarm sounds clear.', 'Pass');
INSERT INTO S32802.Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) VALUES (2, 2, 2, 4, 'Minor scuffing near entryway, general wear.', 'Pass');
INSERT INTO S32802.Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) VALUES (3, 1, 3, 1, 'No power. Battery needs replacement.', 'Maintenance Required');
INSERT INTO S32802.Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) VALUES (4, 6, 3, 2, 'Toilet flapper needs replacement, constantly running.', 'Maintenance Required');
INSERT INTO S32802.Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) VALUES (5, 5, 4, 5, 'All kitchen appliances tested and fully functional.', 'Pass');
INSERT INTO S32802.Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) VALUES (6, 9, 5, 1, 'Cracked tile in kitchen, severe leak coming from under the sink.', 'Maintenance Required');
INSERT INTO S32802.Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) VALUES (7, 1, 6, 5, 'Tested and passed again.', 'Pass');
INSERT INTO S32802.Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) VALUES (8, 2, 7, 3, 'Small nail hole found in bedroom.', 'Fail');
INSERT INTO S32802.Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) VALUES (9, 3, 8, 4, 'Carpet stain remains in living room.', 'Maintenance Required');
INSERT INTO S32802.Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) VALUES (10, 4, 9, 5, 'Windows are secure and seals are tight.', 'Pass');
GO

-- 12. PHOTO_DOCUMENT
INSERT INTO S32802.Photo_Document (id, Checklist_Item_Response_id, filePath, description) VALUES (1, 2, '/photos/unit2/scuff_entry.jpg', 'Close-up of scuff marks on wall.');
INSERT INTO S32802.Photo_Document (id, Checklist_Item_Response_id, filePath, description) VALUES (2, 3, '/photos/unit3/smoke_detector_dead.jpg', 'Smoke detector unit with dead light.');
INSERT INTO S32802.Photo_Document (id, Checklist_Item_Response_id, filePath, description) VALUES (3, 6, '/photos/unit9/kitchen_leak_source.mp4', 'Video evidence of the water leak under the sink.');
INSERT INTO S32802.Photo_Document (id, Checklist_Item_Response_id, filePath, description) VALUES (4, 8, '/photos/unit2/nail_hole.jpg', 'Small hole in wall of master bedroom.');
INSERT INTO S32802.Photo_Document (id, Checklist_Item_Response_id, filePath, description) VALUES (5, 9, '/photos/unit3/carpet_stain.jpg', 'Picture of the recurring stain.');
INSERT INTO S32802.Photo_Document (id, Checklist_Item_Response_id, filePath, description) VALUES (6, 1, '/photos/unit1/smoke_detector_working.jpg', 'Picture confirming smoke detector is functional.');
INSERT INTO S32802.Photo_Document (id, Checklist_Item_Response_id, filePath, description) VALUES (7, 4, '/photos/unit3/running_toilet.jpg', 'Picture of toilet tank running.');
INSERT INTO S32802.Photo_Document (id, Checklist_Item_Response_id, filePath, description) VALUES (8, 5, '/photos/unit4/kitchen_appliances.jpg', 'Picture of working stove and fridge.');
INSERT INTO S32802.Photo_Document (id, Checklist_Item_Response_id, filePath, description) VALUES (9, 7, '/photos/unit1/second_check.jpg', 'General overview of living room during second inspection.');
INSERT INTO S32802.Photo_Document (id, Checklist_Item_Response_id, filePath, description) VALUES (10, 10, '/photos/unit4/window_seal.jpg', 'Close-up of window seal.');
GO

-- 13. REPAIR_VENDOR
INSERT INTO S32802.Repair_Vendor (id, companyName, contactPhone, specialty) VALUES (1, 'QuickFix Plumbing', '555-2001', 'Plumbing');
INSERT INTO S32802.Repair_Vendor (id, companyName, contactPhone, specialty) VALUES (2, 'Electro-Mend LLC', '555-2002', 'Electrical');
INSERT INTO S32802.Repair_Vendor (id, companyName, contactPhone, specialty) VALUES (3, 'Handy Builders Inc.', '555-2003', 'General Repair');
INSERT INTO S32802.Repair_Vendor (id, companyName, contactPhone, specialty) VALUES (4, 'AirFlow HVAC', '555-2004', 'HVAC');
INSERT INTO S32802.Repair_Vendor (id, companyName, contactPhone, specialty) VALUES (5, 'Carpet Pro', '555-2005', 'Flooring');
INSERT INTO S32802.Repair_Vendor (id, companyName, contactPhone, specialty) VALUES (6, 'Locksmith Express', '555-2006', 'Security/Locks');
INSERT INTO S32802.Repair_Vendor (id, companyName, contactPhone, specialty) VALUES (7, 'Appliance Doctor', '555-2007', 'Appliances');
INSERT INTO S32802.Repair_Vendor (id, companyName, contactPhone, specialty) VALUES (8, 'Gutter Guys', '555-2008', 'Roofing/Siding');
INSERT INTO S32802.Repair_Vendor (id, companyName, contactPhone, specialty) VALUES (9, 'Drain Relief', '555-2009', 'Plumbing');
INSERT INTO S32802.Repair_Vendor (id, companyName, contactPhone, specialty) VALUES (10, 'Paint & Drywall Co.', '555-2010', 'Painting/Drywall');
GO

-- 14. MAINTENANCE_REQUEST
INSERT INTO S32802.Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) VALUES (1, 3, 3, 3, '2025-11-06 09:00:00', 'Smoke detector dead and running toilet.', 'High', 'Assigned');
INSERT INTO S32802.Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) VALUES (2, 9, 5, 9, '2025-12-15 17:00:00', 'Urgent kitchen sink leak and cracked tile.', 'Urgent', 'Open');
INSERT INTO S32802.Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) VALUES (3, 2, 2, 2, '2025-11-06 10:00:00', 'Minor wall scuffing repair (low priority).', 'Routine', 'Closed');
INSERT INTO S32802.Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) VALUES (4, 3, 8, 3, '2025-12-16 11:00:00', 'Follow-up on unresolved items from report 8.', 'High', 'Open');
INSERT INTO S32802.Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) VALUES (5, 9, 10, 9, '2025-12-16 12:00:00', 'Additional minor leak in bathroom.', 'Routine', 'Open');
INSERT INTO S32802.Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) VALUES (6, 5, 4, 5, '2025-11-01 14:00:00', 'Tenant submitted request for AC filter change.', 'Routine', 'Closed');
INSERT INTO S32802.Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) VALUES (7, 1, 1, 1, '2025-10-05 16:00:00', 'Clogged drain in master bathroom.', 'Medium', 'Assigned');
INSERT INTO S32802.Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) VALUES (8, 8, 7, 8, '2025-12-01 10:00:00', 'Faulty light switch in dining room.', 'Routine', 'Closed');
INSERT INTO S32802.Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) VALUES (9, 10, 1, 10, '2025-10-10 11:00:00', 'General plumbing noise.', 'Medium', 'Open');
INSERT INTO S32802.Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) VALUES (10, 6, 4, 6, '2025-11-20 12:00:00', 'Faulty garage door opener.', 'Medium', 'Assigned');
GO

-- 15. REQUEST_VENDOR_ASSIGNMENT
INSERT INTO S32802.Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) VALUES (1, 1, '2025-11-06', 150.00);
INSERT INTO S32802.Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) VALUES (2, 1, '2025-12-15', 550.00);
INSERT INTO S32802.Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) VALUES (3, 10, '2025-11-07', 75.00);
INSERT INTO S32802.Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) VALUES (4, 2, '2025-12-16', 120.00);
INSERT INTO S32802.Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) VALUES (5, 9, '2025-12-16', 300.00);
INSERT INTO S32802.Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) VALUES (6, 4, '2025-11-02', 50.00);
INSERT INTO S32802.Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) VALUES (7, 9, '2025-10-06', 100.00);
INSERT INTO S32802.Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) VALUES (8, 2, '2025-12-02', 80.00);
INSERT INTO S32802.Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) VALUES (9, 1, '2025-10-11', 250.00);
INSERT INTO S32802.Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) VALUES (10, 3, '2025-11-21', 150.00);
GO