drop procedure if exists assign_inspection_to_least_busy;
drop procedure if exists process_urgent_maintenance_budget;
go

-- --------------------------------------------------------------------------------------
-- PROCEDURE 1:  ASSIGN_INSPECTION_TO_LEAST_BUSY(T-SQL)
-- --------------------------------------------------------------------------------------
-- This procedure determines which inspector has the fewest scheduled inspections
-- in the target week and automatically assigns the new inspection to them.
-- It returns the ID of the assigned inspector.

create procedure assign_inspection_to_least_busy
    @unitid int,
    @tenantid int,
    @insttypeid int,
    @scheduleddate date,
    @scheduledtime datetime,
    @assignedInspectorId int output
as
begin
    set nocount on;
    begin try
        -- Start a transaction to ensure either everything or nothing is saved
        begin transaction;
        select top 1 @assignedInspectorId = i.id
        from inspector i
                 left join scheduled_inspection si on i.id = si.inspector_id
            and si.scheduleddate between
                dateadd(day, 1 - datepart(weekday, @scheduleddate), @scheduleddate)
                and
                dateadd(day, 7 - datepart(weekday, @scheduleddate), @scheduleddate)
        group by i.id
        order by count(si.id);

        declare @newid int;
        select @newid = isnull(max(id), 0) + 1 from scheduled_inspection;

        insert into scheduled_inspection (id, unit_id, tenant_id, inspector_id, inspection_type_id, scheduleddate, sheduledtime, status)
        values (@newid, @unitid, @tenantid, @assignedInspectorId, @insttypeid, @scheduleddate, @scheduledtime, 'scheduled');

        print 'new inspection ' + cast(@newid as varchar(10)) + ' scheduled and assigned to inspector id ' + cast(@assignedInspectorId as varchar(10));

        commit transaction;
    end try
    begin catch
        if @@trancount > 0 rollback transaction;
        declare @errormessage nvarchar(4000) = error_message();
        raiserror(@errormessage, 16, 1);
    end catch
end;
go



-- --------------------------------------------------------------------------------------
-- PROCEDURE 2: PROCESS_URGENT_MAINTENANCE_BUDGET(T-SQL)
-- --------------------------------------------------------------------------------------
-- This procedure uses a cursor to iterate through all 'Urgent' maintenance requests
-- that are currently 'Open'. It calculates a 10% safety buffer for the estimated costs
-- if a vendor were assigned based on the average specialty cost.

create procedure process_urgent_maintenance_budget
as
begin
    set nocount on;

    declare @reqId int, @unitId int, @desc nvarchar(max);
    declare @avgCost decimal(10,2) = 250.00;

    -- declare t-sql cursor
    declare urgent_cursor cursor for
        select id, unit_id, description
        from maintenance_request
        where priority = 'Urgent' and status = 'Open';

    print '--- processing urgent maintenance budget analysis (t-sql) ---';

    open urgent_cursor;
    fetch next from urgent_cursor into @reqId, @unitId, @desc;

    while @@fetch_status = 0
        begin
            print 'request id: ' + cast(@reqId as varchar(10)) + ' | unit: ' + cast(@unitId as varchar(10));
            print 'description: ' + @desc;
            print 'estimated emergency budget: $' + cast((@avgCost * 1.10) as varchar(20));
            print '----------------------------------------------------';

            fetch next from urgent_cursor into @reqId, @unitId, @desc;
        end

    close urgent_cursor;
    deallocate urgent_cursor;
end;
go