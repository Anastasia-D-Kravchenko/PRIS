drop trigger if exists trg_update_unit_status;
drop trigger if exists trg_prevent_double_booking;
go


-- --------------------------------------------------------------------------------------
-- TRIGGER 1: TRG_UPDATE_UNIT_STATUS (T-SQL)
-- --------------------------------------------------------------------------------------
-- This trigger is FOR EACH ROW. It updates the unit status to 'vacant' only if
-- the inspection status changes to 'completed' and the inspection type is 'Move-Out'.
create trigger trg_update_unit_status
    on scheduled_inspection
    after update
    as
begin
    if update(status)
        begin
            update u
            set u.status = 'vacant'
            from unit u
                     join inserted i on u.id = i.unit_id
                     join inspection_type it on i.inspection_type_id = it.id
            where i.status = 'completed' and lower(it.typename) = 'move-out';
        end
end;
go

-- --------------------------------------------------------------------------------------
-- TRIGGER 2: TRG_PREVENT_DOUBLE_BOOKING (T-SQL)
-- --------------------------------------------------------------------------------------
-- This compound trigger prevents inspectors from having overlapping appointments
-- by checking for conflicts in the AFTER STATEMENT section.
create trigger trg_prevent_double_booking
    on scheduled_inspection
    after insert, update
    as
begin
    if exists (
        select 1 from scheduled_inspection si
                          join inserted i on si.inspector_id = i.inspector_id
            and si.scheduleddate = i.scheduleddate
            and si.sheduledtime = i.sheduledtime
        where si.id <> i.id and si.status in ('scheduled', 'completed')
    )
        begin
            raiserror('error: inspector is double-booked.', 16, 1);
            rollback transaction;
        end
end;
go