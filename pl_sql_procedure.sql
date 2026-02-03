create sequence scheduled_inspection_seq
    start with 100 -- Start after existing IDs (1-10)
    increment by 1
    nocache;


-- --------------------------------------------------------------------------------------
-- NEW PROCEDURE 1: ASSIGN_INSPECTION_TO_LEAST_BUSY(PL/SQL)
-- --------------------------------------------------------------------------------------
-- This procedure determines which inspector has the fewest scheduled inspections
-- in the target week and automatically assigns the new inspection to them.
-- It returns the ID of the assigned inspector.

create or replace procedure assign_inspection_to_least_busy (
    unitId in number,
    tenantId in number,
    instTypeId in number,
    scheduledDate in date,
    scheduledTime in timestamp,
    assigned_inspector_id out number
)
as
    leastBusy inspector.id%type;
    dummy number; -- Temporary variable to hold the workload count
    newInstId scheduled_inspection.id%type;

    -- This cursor identifies the inspector with the fewest jobs in the target week
    cursor workload is
        select
            i.id,
            count(si.id) as workload -- Count how many inspections are already assigned to them
        from
            inspector i
                left join
            scheduled_inspection si on i.id = si.inspector_id
                and si.scheduleddate between
                    trunc(scheduledDate, 'iw') and trunc(scheduledDate, 'iw') + 6 -- No matter what day of the week your scheduledDate falls on (Wednesday, Friday, etc.), trunc(..., 'iw') resets that date to the preceding Monday at midnight (00:00:00)
                                                                                  -- Since trunc(scheduledDate, 'iw') is Monday, adding 6 days mathematically lands you on the following Sunday
        group by
            i.id
        order by
            workload
            fetch first 1 row only;

begin
    open workload;
    fetch workload into leastBusy, dummy;
    close workload;

    assigned_inspector_id := leastBusy;
    select scheduled_inspection_seq.nextval into newInstId from dual;

    insert into scheduled_inspection (
        id, unit_id, tenant_id, inspector_id, inspection_type_id, scheduleddate, sheduledtime, status
    ) values (
                 newInstId,
                 unitId,
                 tenantId,
                 assigned_inspector_id,
                 instTypeId,
                 scheduledDate,
                 scheduledTime,
                 'Scheduled'
             );

    dbms_output.put_line('new inspection ' || newInstId || ' scheduled for ' || to_char(scheduledDate, 'YYYY-MM-DD') || ' and assigned to Inspector ID ' || assigned_inspector_id);
    commit;
    
exception
    when others then
        rollback;
        dbms_output.put_line('an error occurred: ' || sqlerrm);
end;




-- --------------------------------------------------------------------------------------
-- PROCEDURE 2: PROCESS_URGENT_MAINTENANCE_BUDGET(PL/SQL)
-- --------------------------------------------------------------------------------------
-- This procedure uses a cursor to iterate through all 'Urgent' maintenance requests
-- that are currently 'Open'. It calculates a 10% safety buffer for the estimated costs
-- if a vendor were assigned based on the average specialty cost.

create or replace procedure process_urgent_maintenance_budget
as
    cursor urgent_reqs is
        select id, unit_id, description
        from maintenance_request
        where priority = 'Urgent' and status = 'Open';

    reqId maintenance_request.id%type;
    unitId maintenance_request.unit_id%type;
    desk maintenance_request.description%type;
    avgCost number := 250.00;
begin
    dbms_output.put_line('--- processing urgent maintenance budget analysis ---');

    open urgent_reqs;
    loop
        fetch urgent_reqs into reqId, unitId, desk;
        exit when urgent_reqs%notfound;

        dbms_output.put_line('request ID: ' || reqId || ' | unit: ' || unitId);
        dbms_output.put_line('description: ' || desk);
        dbms_output.put_line('estimated emergency budget: $' || (avgCost * 1.10));
        dbms_output.put_line('----------------------------------------------------');
    end loop;
    close urgent_reqs;

exception
    when others then
        if urgent_reqs%isopen then close urgent_reqs; end if;
        dbms_output.put_line('error: ' || sqlerrm);
end process_urgent_maintenance_budget;