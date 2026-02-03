-- DML Script: insert Statements (10 Records Each)

-- 1. ADDRESS (No dependencies)
insert into Address (id, address, city, zipCode) values (1, '123 Main St', 'Anytown', '100001');
insert into Address (id, address, city, zipCode) values (2, '45 Oak Ave', 'Anytown', '100001');
insert into Address (id, address, city, zipCode) values (3, '78 Elm Blvd', 'Metropolis', '200002');
insert into Address (id, address, city, zipCode) values (4, '10 Pine Ln', 'Metropolis', '200002');
insert into Address (id, address, city, zipCode) values (5, '22 Cedar Dr', 'Springfield', '300003');
insert into Address (id, address, city, zipCode) values (6, '33 Birch Rd', 'Springfield', '300003');
insert into Address (id, address, city, zipCode) values (7, '55 Maple Pk', 'Riverside', '400004');
insert into Address (id, address, city, zipCode) values (8, '66 Willow Wy', 'Riverside', '400004');
insert into Address (id, address, city, zipCode) values (9, '77 Poplar Ct', 'Capital City', '500005');
insert into Address (id, address, city, zipCode) values (10, '88 Aspen Cir', 'Capital City', '500005');

-- 2. PROPERTY (Depends on Address)
insert into Property (id, addressId, type, yearBuilt) values (1, 1, 'Single-Family', 1995);
insert into Property (id, addressId, type, yearBuilt) values (2, 2, 'Condo', 2010);
insert into Property (id, addressId, type, yearBuilt) values (3, 3, 'Apartment Complex', 2018);
insert into Property (id, addressId, type, yearBuilt) values (4, 4, 'Townhouse', 2005);
insert into Property (id, addressId, type, yearBuilt) values (5, 5, 'Single-Family', 1980);
insert into Property (id, addressId, type, yearBuilt) values (6, 6, 'Condo', 2015);
insert into Property (id, addressId, type, yearBuilt) values (7, 7, 'Apartment Complex', 2020);
insert into Property (id, addressId, type, yearBuilt) values (8, 8, 'Townhouse', 2008);
insert into Property (id, addressId, type, yearBuilt) values (9, 9, 'Single-Family', 1970);
insert into Property (id, addressId, type, yearBuilt) values (10, 10, 'Condo', 2012);

-- 3. UNIT (Depends on Property)
insert into Unit (id, unitNumber, Property_id, bedroom, bathroom, status) values (1, 'A1', 1, 3, 2, 'Occupied');
insert into Unit (id, unitNumber, Property_id, bedroom, bathroom, status) values (2, 'B2', 2, 2, 2, 'Occupied');
insert into Unit (id, unitNumber, Property_id, bedroom, bathroom, status) values (3, '101', 3, 1, 1, 'Occupied');
insert into Unit (id, unitNumber, Property_id, bedroom, bathroom, status) values (4, '102', 3, 2, 1, 'Vacant');
insert into Unit (id, unitNumber, Property_id, bedroom, bathroom, status) values (5, 'T1', 4, 3, 3, 'Occupied');
insert into Unit (id, unitNumber, Property_id, bedroom, bathroom, status) values (6, '2A', 5, 4, 2, 'Occupied');
insert into Unit (id, unitNumber, Property_id, bedroom, bathroom, status) values (7, '3B', 6, 1, 1, 'Vacant');
insert into Unit (id, unitNumber, Property_id, bedroom, bathroom, status) values (8, '405', 7, 2, 2, 'Occupied');
insert into Unit (id, unitNumber, Property_id, bedroom, bathroom, status) values (9, '406', 7, 3, 2, 'Occupied');
insert into Unit (id, unitNumber, Property_id, bedroom, bathroom, status) values (10, 'T2', 8, 4, 3, 'Occupied');

-- 4. TENANT (No dependencies, but links to the system's focus)
insert into Tenant (id, firstName, lastName, phoneContact, emailContact) values (1, 'Alice', 'Smith', '555-1001', 'alice.s@example.com');
insert into Tenant (id, firstName, lastName, phoneContact, emailContact) values (2, 'Bob', 'Johnson', '555-1002', 'bob.j@example.com');
insert into Tenant (id, firstName, lastName, phoneContact, emailContact) values (3, 'Charlie', 'Brown', '555-1003', 'charlie.b@example.com');
insert into Tenant (id, firstName, lastName, phoneContact, emailContact) values (4, 'Diana', 'Prince', '555-1004', 'diana.p@example.com');
insert into Tenant (id, firstName, lastName, phoneContact, emailContact) values (5, 'Ethan', 'Hunt', '555-1005', 'ethan.h@example.com');
insert into Tenant (id, firstName, lastName, phoneContact, emailContact) values (6, 'Fiona', 'Glenanne', '555-1006', 'fiona.g@example.com');
insert into Tenant (id, firstName, lastName, phoneContact, emailContact) values (7, 'George', 'Michael', '555-1007', 'george.m@example.com');
insert into Tenant (id, firstName, lastName, phoneContact, emailContact) values (8, 'Hannah', 'Montana', '555-1008', 'hannah.m@example.com');
insert into Tenant (id, firstName, lastName, phoneContact, emailContact) values (9, 'Ian', 'Curtis', '555-1009', 'ian.c@example.com');
insert into Tenant (id, firstName, lastName, phoneContact, emailContact) values (10, 'Jasmine', 'Lee', '555-1010', 'jasmine.l@example.com');

-- 5. INSPECTOR (No dependencies)
insert into Inspector (id, firstName, lastName, specialty) values (1, 'Sam', 'Spade', 'General Inspection');
insert into Inspector (id, firstName, lastName, specialty) values (2, 'Jessica', 'Fletcher', 'Safety and Codes');
insert into Inspector (id, firstName, lastName, specialty) values (3, 'Sherlock', 'Holmes', 'Detailed Assessment');
insert into Inspector (id, firstName, lastName, specialty) values (4, 'Nancy', 'Drew', 'Move-In Specialist');
insert into Inspector (id, firstName, lastName, specialty) values (5, 'Harry', 'Potter', 'HVAC/Plumbing');
insert into Inspector (id, firstName, lastName, specialty) values (6, 'Hermione', 'Granger', 'Electrical Systems');
insert into Inspector (id, firstName, lastName, specialty) values (7, 'Ron', 'Weasley', 'General Inspection');
insert into Inspector (id, firstName, lastName, specialty) values (8, 'Luna', 'Lovegood', 'Safety and Codes');
insert into Inspector (id, firstName, lastName, specialty) values (9, 'Severus', 'Snape', 'Detailed Assessment');
insert into Inspector (id, firstName, lastName, specialty) values (10, 'Albus', 'Dumbledore', 'Move-Out Specialist');

-- 6. INSPECTION_TYPE (No dependencies)
insert into Inspection_Type (id, typeName, description) values (1, 'Move-In', 'Inspection done before tenant takes occupancy.');
insert into Inspection_Type (id, typeName, description) values (2, 'Quarterly', 'Routine inspection every three months.');
insert into Inspection_Type (id, typeName, description) values (3, 'Move-Out', 'Final inspection after tenant vacates.');
insert into Inspection_Type (id, typeName, description) values (4, 'Annual', 'Comprehensive yearly review.');
insert into Inspection_Type (id, typeName, description) values (5, 'Emergency', 'Inspection for urgent issues.');
insert into Inspection_Type (id, typeName, description) values (6, 'Mid-Lease', 'Check-up halfway through a lease term.');
insert into Inspection_Type (id, typeName, description) values (7, 'Pre-Lease', 'Inspection before listing unit.');
insert into Inspection_Type (id, typeName, description) values (8, 'Post-Repair', 'Follow-up after major maintenance.');
insert into Inspection_Type (id, typeName, description) values (9, 'Safety Check', 'Focus on fire/safety equipment.');
insert into Inspection_Type (id, typeName, description) values (10, 'Pest Control', 'Specific inspection for pest activity.');

-- 7. CHECKLIST_ITEM (No dependencies)
insert into Checklist_Item (id, itemText, ratingScale) values (1, 'Smoke Detector Functionality', 'Pass/Fail');
insert into Checklist_Item (id, itemText, ratingScale) values (2, 'Wall Condition (Scratches/Holes)', '1-5');
insert into Checklist_Item (id, itemText, ratingScale) values (3, 'Carpet Cleanliness', '1-5');
insert into Checklist_Item (id, itemText, ratingScale) values (4, 'Window Seals/Integrity', '1-5');
insert into Checklist_Item (id, itemText, ratingScale) values (5, 'Appliance Functionality', 'Pass/Fail');
insert into Checklist_Item (id, itemText, ratingScale) values (6, 'Toilet Flushing/Sealing', 'Pass/Fail');
insert into Checklist_Item (id, itemText, ratingScale) values (7, 'Door Lock Security', '1-5');
insert into Checklist_Item (id, itemText, ratingScale) values (8, 'Light Fixture Working', 'Pass/Fail');
insert into Checklist_Item (id, itemText, ratingScale) values (9, 'Grout/Tile Condition', '1-5');
insert into Checklist_Item (id, itemText, ratingScale) values (10, 'Yard/Balcony Condition', '1-5');

-- 8. INSPECTION_TYPE_CHECKLIST (Depends on Inspection_Type and Checklist_Item)
insert into Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) values (1, 1); -- Move-In: Smoke Detector
insert into Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) values (1, 2); -- Move-In: Walls
insert into Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) values (1, 3); -- Move-In: Carpet
insert into Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) values (2, 1); -- Quarterly: Smoke Detector
insert into Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) values (2, 5); -- Quarterly: Appliances
insert into Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) values (3, 1); -- Move-Out: Smoke Detector
insert into Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) values (3, 2); -- Move-Out: Walls
insert into Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) values (3, 3); -- Move-Out: Carpet
insert into Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) values (4, 4); -- Annual: Windows
insert into Inspection_Type_Checklist (Inspection_Type_id, Checklist_Item_id) values (5, 6); -- Emergency: Toilet

-- 9. SCHEDULED_INSPECTION (Depends on Unit, Tenant, Inspector, Inspection_Type)
-- Note: Tenant IDs 1-10 are assigned to Unit IDs 1-10 respectively for simplicity here.
insert into Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) values (1, 1, 1, 1, 1, date '2025-10-01', timestamp '2025-10-01 10:00:00', 'Completed');
insert into Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) values (2, 2, 2, 2, 2, date '2025-11-05', timestamp '2025-11-05 14:00:00', 'Completed');
insert into Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) values (3, 3, 3, 3, 2, date '2025-11-05', timestamp '2025-11-05 10:00:00', 'Completed');
insert into Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) values (4, 5, 5, 4, 1, date '2025-10-15', timestamp '2025-10-15 11:30:00', 'Completed');
insert into Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) values (5, 6, 6, 5, 3, date '2025-12-10', timestamp '2025-12-10 09:00:00', 'Completed');
insert into Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) values (6, 8, 8, 1, 4, date '2026-01-20', timestamp '2026-01-20 13:00:00', 'Scheduled');
insert into Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) values (7, 9, 9, 2, 5, date '2025-12-15', timestamp '2025-12-15 15:00:00', 'Completed');
insert into Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) values (8, 10, 10, 3, 6, date '2026-02-01', timestamp '2026-02-01 11:00:00', 'Canceled');
insert into Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) values (9, 3, 3, 4, 2, date '2026-02-15', timestamp '2026-02-15 10:00:00', 'Scheduled');
insert into Scheduled_Inspection (id, Unit_id, Tenant_id, Inspector_id, Inspection_Type_id, scheduledDate, sheduledTime, status) values (10, 1, 1, 5, 4, date '2026-03-01', timestamp '2026-03-01 14:00:00', 'Scheduled');

-- 10. INSPECTION_REPORT (Depends on Scheduled_Inspection)
insert into Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) values (1, 1, timestamp '2025-10-01 12:00:00', 'Good', 'Initial inspection complete, unit in excellent shape.');
insert into Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) values (2, 2, timestamp '2025-11-05 16:00:00', 'Satisfactory', 'Minor wall scuffing noted, but overall condition is acceptable.');
insert into Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) values (3, 3, timestamp '2025-11-05 12:00:00', 'Needs Maintenance', 'Smoke detector battery dead and toilet is running constantly.');
insert into Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) values (4, 4, timestamp '2025-10-15 13:30:00', 'Excellent', 'All systems checked out perfectly for move-in.');
insert into Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) values (5, 7, timestamp '2025-12-15 16:00:00', 'Urgent Attention', 'Reported leak in the kitchen sink. Requires immediate plumbing vendor.');
insert into Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) values (6, 1, timestamp '2025-12-15 12:00:00', 'Good', 'Second inspection on Unit 1. No new issues.');
insert into Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) values (7, 2, timestamp '2025-12-15 16:00:00', 'Satisfactory', 'Quarterly check-up, minor wear and tear.');
insert into Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) values (8, 3, timestamp '2025-12-15 12:00:00', 'Needs Maintenance', 'Follow-up on previous items still pending.');
insert into Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) values (9, 4, timestamp '2025-12-15 13:30:00', 'Excellent', 'Final check for move-in, perfect score.');
insert into Inspection_Report (id, scheduled_Inspection_id, reportDate, overallConditionStatus, summary) values (10, 7, timestamp '2025-12-16 10:00:00', 'Urgent Attention', 'Resolved leak confirmed. Second issue found.');

-- 11. CHECKLIST_ITEM_RESPONSE (Depends on Checklist_Item and Inspection_Report)
insert into Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) values (1, 1, 1, 5, 'Battery is new and alarm sounds clear.', 'Pass');
insert into Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) values (2, 2, 2, 4, 'Minor scuffing near entryway, general wear.', 'Pass');
insert into Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) values (3, 1, 3, 1, 'No power. Battery needs replacement.', 'Maintenance Required');
insert into Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) values (4, 6, 3, 2, 'Toilet flapper needs replacement, constantly running.', 'Maintenance Required');
insert into Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) values (5, 5, 4, 5, 'All kitchen appliances tested and fully functional.', 'Pass');
insert into Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) values (6, 9, 5, 1, 'Cracked tile in kitchen, severe leak coming from under the sink.', 'Maintenance Required');
insert into Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) values (7, 1, 6, 5, 'Tested and passed again.', 'Pass');
insert into Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) values (8, 2, 7, 3, 'Small nail hole found in bedroom.', 'Fail');
insert into Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) values (9, 3, 8, 4, 'Carpet stain remains in living room.', 'Maintenance Required');
insert into Checklist_Item_Response (id, checklist_Item_id, inspection_Report_id, inspectorRating, inspectorNotes, maintenanceStatus) values (10, 4, 9, 5, 'Windows are secure and seals are tight.', 'Pass');

-- 12. PHOTO_DOCUMENT (Depends on Checklist_Item_Response)
insert into Photo_Document (id, Checklist_Item_Response_id, filePath, description) values (1, 2, '/photos/unit2/scuff_entry.jpg', 'Close-up of scuff marks on wall.');
insert into Photo_Document (id, Checklist_Item_Response_id, filePath, description) values (2, 3, '/photos/unit3/smoke_detector_dead.jpg', 'Smoke detector unit with dead light.');
insert into Photo_Document (id, Checklist_Item_Response_id, filePath, description) values (3, 6, '/photos/unit9/kitchen_leak_source.mp4', 'Video evidence of the water leak under the sink.');
insert into Photo_Document (id, Checklist_Item_Response_id, filePath, description) values (4, 8, '/photos/unit2/nail_hole.jpg', 'Small hole in wall of master bedroom.');
insert into Photo_Document (id, Checklist_Item_Response_id, filePath, description) values (5, 9, '/photos/unit3/carpet_stain.jpg', 'Picture of the recurring stain.');
insert into Photo_Document (id, Checklist_Item_Response_id, filePath, description) values (6, 1, '/photos/unit1/smoke_detector_working.jpg', 'Picture confirming smoke detector is functional.');
insert into Photo_Document (id, Checklist_Item_Response_id, filePath, description) values (7, 4, '/photos/unit3/running_toilet.jpg', 'Picture of toilet tank running.');
insert into Photo_Document (id, Checklist_Item_Response_id, filePath, description) values (8, 5, '/photos/unit4/kitchen_appliances.jpg', 'Picture of working stove and fridge.');
insert into Photo_Document (id, Checklist_Item_Response_id, filePath, description) values (9, 7, '/photos/unit1/second_check.jpg', 'General overview of living room during second inspection.');
insert into Photo_Document (id, Checklist_Item_Response_id, filePath, description) values (10, 10, '/photos/unit4/window_seal.jpg', 'Close-up of window seal.');

-- 13. MAINTENANCE_REQUEST (Depends on Unit, Inspection_Report, Tenant)
insert into Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) values (1, 3, 3, 3, timestamp '2025-11-06 09:00:00', 'Smoke detector dead and running toilet.', 'High', 'Assigned');
insert into Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) values (2, 9, 5, 9, timestamp '2025-12-15 17:00:00', 'Urgent kitchen sink leak and cracked tile.', 'Urgent', 'Open');
insert into Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) values (3, 2, 2, 2, timestamp '2025-11-06 10:00:00', 'Minor wall scuffing repair (low priority).', 'Routine', 'Closed');
insert into Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) values (4, 3, 8, 3, timestamp '2025-12-16 11:00:00', 'Follow-up on unresolved items from report 8.', 'High', 'Open');
insert into Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) values (5, 9, 10, 9, timestamp '2025-12-16 12:00:00', 'Additional minor leak in bathroom.', 'Routine', 'Open');
insert into Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) values (6, 5, 4, 5, timestamp '2025-11-01 14:00:00', 'Tenant submitted request for AC filter change.', 'Routine', 'Closed');
insert into Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) values (7, 1, 1, 1, timestamp '2025-10-05 16:00:00', 'Clogged drain in master bathroom.', 'Medium', 'Assigned');
insert into Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) values (8, 8, 7, 8, timestamp '2025-12-01 10:00:00', 'Faulty light switch in dining room.', 'Routine', 'Closed');
insert into Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) values (9, 10, 1, 10, timestamp '2025-10-10 11:00:00', 'General plumbing noise.', 'Medium', 'Open');
insert into Maintenance_Request (id, Unit_id, Inspection_Report_id, Tenant_id, dateSubmitted, description, Priority, Status) values (10, 6, 4, 6, timestamp '2025-11-20 12:00:00', 'Faulty garage door opener.', 'Medium', 'Assigned');

-- 14. REPAIR_VENDOR (No dependencies)
insert into Repair_Vendor (id, companyName, contactPhone, specialty) values (1, 'QuickFix Plumbing', '555-2001', 'Plumbing');
insert into Repair_Vendor (id, companyName, contactPhone, specialty) values (2, 'Electro-Mend LLC', '555-2002', 'Electrical');
insert into Repair_Vendor (id, companyName, contactPhone, specialty) values (3, 'Handy Builders Inc.', '555-2003', 'General Repair');
insert into Repair_Vendor (id, companyName, contactPhone, specialty) values (4, 'AirFlow HVAC', '555-2004', 'HVAC');
insert into Repair_Vendor (id, companyName, contactPhone, specialty) values (5, 'Carpet Pro', '555-2005', 'Flooring');
insert into Repair_Vendor (id, companyName, contactPhone, specialty) values (6, 'Locksmith Express', '555-2006', 'Security/Locks');
insert into Repair_Vendor (id, companyName, contactPhone, specialty) values (7, 'Appliance Doctor', '555-2007', 'Appliances');
insert into Repair_Vendor (id, companyName, contactPhone, specialty) values (8, 'Gutter Guys', '555-2008', 'Roofing/Siding');
insert into Repair_Vendor (id, companyName, contactPhone, specialty) values (9, 'Drain Relief', '555-2009', 'Plumbing');
insert into Repair_Vendor (id, companyName, contactPhone, specialty) values (10, 'Paint & Drywall Co.', '555-2010', 'Painting/Drywall');

-- 15. REQUEST_VENDOR_ASSIGNMENT (Depends on Maintenance_Request and Repair_Vendor)
insert into Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) values (1, 1, date '2025-11-06', 150.00); -- Request 1 to QuickFix Plumbing
insert into Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) values (2, 1, date '2025-12-15', 550.00); -- Request 2 to QuickFix Plumbing
insert into Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) values (3, 10, date '2025-11-07', 75.00); -- Request 3 to Paint & Drywall
insert into Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) values (4, 2, date '2025-12-16', 120.00); -- Request 4 to Electro-Mend
insert into Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) values (5, 9, date '2025-12-16', 300.00); -- Request 5 to Drain Relief
insert into Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) values (6, 4, date '2025-11-02', 50.00); -- Request 6 to AirFlow HVAC
insert into Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) values (7, 9, date '2025-10-06', 100.00); -- Request 7 to Drain Relief
insert into Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) values (8, 2, date '2025-12-02', 80.00); -- Request 8 to Electro-Mend
insert into Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) values (9, 1, date '2025-10-11', 250.00); -- Request 9 to QuickFix Plumbing
insert into Request_Vendor_Assignment (Maintenance_Request_id, Repair_Vendor_id, dateAssigned, estimatedCost) values (10, 3, date '2025-11-21', 150.00); -- Request 10 to Handy Builders

-- Commit all changes
COMMIT;

-- End of DML