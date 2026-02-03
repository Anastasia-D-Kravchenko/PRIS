-- set serveroutput on;

declare
    v_assigned_id number;
begin
    -- test procedure 1 assign_inspection_to_least_busy
    -- assigning a move-in inspection (id: 1) for unit 4 and tenant 4 on october 20, 2025
    dbms_output.put_line('testing procedure 1: assignment logic');
    assign_inspection_to_least_busy(
            unitid => 4,
            tenantid => 4,
            insttypeid => 1,
            scheduleddate => to_date('2025-10-20', 'yyyy-mm-dd'),
            scheduledtime => to_timestamp('2025-10-20 10:00:00', 'yyyy-mm-dd hh24:mi:ss'),
            assigned_inspector_id => v_assigned_id
    );
    dbms_output.put_line('result: inspector ' || v_assigned_id || ' was selected based on workload.');
    dbms_output.put_line(' ');

    -- test procedure 2 process_urgent_maintenance_budget
    dbms_output.put_line('testing procedure 2: cursor-based budget report');
    process_urgent_maintenance_budget();
end;

-- 1. Testing trigger 1 trg_update_unit_status
select it.typename
from scheduled_inspection si
         join inspection_type it on si.inspection_type_id = it.id
where si.id = 5;

-- test trigger 2
begin
    -- use a very high ID (e.g., 999) that definitely doesn't exist
    insert into scheduled_inspection (id, unit_id, tenant_id, inspector_id, inspection_type_id, scheduleddate, sheduledtime, status)
    values (999, 2, 2, 1, 2, date '2025-10-01', timestamp '2025-10-01 10:00:00', 'scheduled');
exception
    when others then
        dbms_output.put_line('trigger caught it: ' || sqlerrm);
end;