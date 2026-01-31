-- trigger 1 auto insert log when a new complaint is filed

create or replace trigger new_complaint
after INSERT
on complaints 
for each row
begin
    insert into COMPLAINT_LOG(complaint_id,action) values (:new.complaint_id, 'New complaint filed by the user');
end;
/

--trigger 2 auto insert log when complaint status changes

create or replace trigger status_change
after update 
of status_id on complaints
for each ROW
when (old.status_id != new.status_id)
BEGIN
    insert into complaint_log(complaint_id,action) values (:new.complaint_id,'Complaint status changed');
    DBMS_OUTPUT.PUT_LINE('Status updated for Complaint ID: ' || :NEW.complaint_id);
end;
/

--trigger 3: auto insert log when officer is changed/assigned

create or replace trigger officer_assignment
after UPDATE
of officer_id on complaints
for each row
when (old.officer_id != new.officer_id)
BEGIN
    insert into complaint_log (complaint_id, action) values (:new.complaint_id,'Officer assigned/changed for this complaint');
    DBMS_OUTPUT.PUT_LINE('Officer changed');
end;
/
