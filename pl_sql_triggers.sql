-- --------------------------------------------------------------------------------------
-- TRIGGER 1: TRG_UPDATE_UNIT_STATUS (PL/SQL)
-- --------------------------------------------------------------------------------------
-- This trigger is FOR EACH ROW. It updates the unit status to 'vacant' only if
-- the inspection status changes to 'completed' and the inspection type is 'Move-Out'.
create or replace trigger trg_update_unit_status
    after update of status
    on scheduled_inspection
    for each row
declare
    inspection_type_name inspection_type.typename%type;
begin
    if :new.status = 'completed' then
        select typename
        into inspection_type_name
        from inspection_type
        where id = :new.inspection_type_id;

        if lower(inspection_type_name) = 'move-out' then
            update unit
            set status = 'vacant'
            where id = :new.unit_id;
        end if;
    end if;
end;

-- --------------------------------------------------------------------------------------
-- TRIGGER 2: TRG_PREVENT_DOUBLE_BOOKING (PL/SQL)
-- --------------------------------------------------------------------------------------
-- This compound trigger prevents inspectors from having overlapping appointments
-- by checking for conflicts in the AFTER STATEMENT section.
create or replace trigger trg_prevent_double_booking
    after insert or update on scheduled_inspection
begin
    for r in (
        select si1.inspector_id, si1.scheduleddate, si1.sheduledtime
        from scheduled_inspection si1
                 join scheduled_inspection si2
                      on si1.inspector_id = si2.inspector_id
                          and si1.scheduleddate = si2.scheduleddate
                          and si1.sheduledtime = si2.sheduledtime
        where si1.id != si2.id
          and si1.status in ('scheduled', 'completed')
          and si2.status in ('scheduled', 'completed')
        ) loop
            -- if the loop finds even one record, we raise the error
            raise_application_error(-20001, 'error: inspector ' || r.inspector_id || ' is double-booked.');
        end loop;
end;