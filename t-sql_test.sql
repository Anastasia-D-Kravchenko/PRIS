set nocount on;

-- test procedure 1: assign_inspection_to_least_busy
print 'testing procedure 1: assignment logic';
declare @new_inspector_id int;
exec assign_inspection_to_least_busy
     @unitid = 7,
     @tenantid = 7,
     @insttypeid = 1,
     @scheduleddate = '2025-10-25',
     @scheduledtime = '2025-10-25 09:00:00',
     @assignedInspectorId = @new_inspector_id output;

print 'successfully assigned to inspector: ' + cast(@new_inspector_id as varchar(10));
print ' ';

-- test procedure 2: process_urgent_maintenance_budget
print 'testing procedure 2: cursor-based budget report';
exec process_urgent_maintenance_budget;

set nocount on;

-- 1. Testing trigger 1 trg_update_unit_status
print '--- testing trigger 1: move-out vacancy logic ---';
-- check unit 6 current status
select status from unit where id = 6;

-- update the move-out inspection to completed
update scheduled_inspection
set status = 'completed'
where unit_id = 6 and inspection_type_id = 3;

-- verify status changed to 'vacant'
select status from unit where id = 6;
print ' ';

-- 2. Testing trigger 2 trg_prevent_double_booking
print '--- testing trigger 2: double-booking prevention ---';
begin try
    -- attempt to book inspector 1 for a time they already have (2025-10-01 10:00:00)
    insert into scheduled_inspection (id, unit_id, tenant_id, inspector_id, inspection_type_id, scheduleddate, sheduledtime, status)
    values (101, 2, 2, 1, 2, '2025-10-01', '2025-10-01 10:00:00', 'scheduled');
end try
begin catch
    print 'error caught: ' + error_message();
end catch;