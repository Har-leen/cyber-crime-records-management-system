create or replace procedure show_user_complaints(p_user_id in number)
as
    cursor c_user_complaints IS
    select complaint_id,title,priority,created_at from complaints where user_id = p_user_id order by created_at desc;

    v_id complaints.complaint_id%type;
    v_title complaints.title%type;
    v_priority complaints.priority%type;
    v_date complaints.created_at%type;
     no_records BOOLEAN := TRUE;
begin
    open c_user_complaints;
    LOOP
            fetch c_user_complaints into v_id,v_title,v_priority,v_date;
            exit when c_user_complaints%NOTFOUND;
            no_records := FALSE;
            dbms_output.put_line('Complaint ID: ' || v_id ||
            ' | Title: ' || v_title ||
            ' | Priority: ' || v_priority ||
            ' | Filed On: ' || v_date);
    END LOOP;

    close c_user_complaints;
    IF no_records THEN
        DBMS_OUTPUT.PUT_LINE('No complaints found for this user.');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        IF c_user_complaints%ISOPEN THEN
            CLOSE c_user_complaints;
        END IF;
end;

--------------------------------------------------------
-- CURSOR 2: Cases assigned to an Officer
--------------------------------------------------------
CREATE OR REPLACE PROCEDURE show_officer_cases (
    p_officer_id IN NUMBER
)
AS
    CURSOR c_assigned_cases IS
        SELECT complaint_id, title, priority, incident_date
        FROM Complaints
        WHERE officer_id = p_officer_id
        ORDER BY created_at DESC;
BEGIN
    FOR rec IN c_assigned_cases LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Complaint ID: ' || rec.complaint_id ||
            ' | Title: ' || rec.title ||
            ' | Priority: ' || rec.priority ||
            ' | Incident Date: ' || rec.incident_date
        );
    END LOOP;
END;
/

--------------------------------------------------------
-- CURSOR 3: Show complaint details with JOIN
--------------------------------------------------------
CREATE OR REPLACE PROCEDURE show_complaint_details
AS
    CURSOR c_complaints IS
        SELECT 
            c.complaint_id,
            u.first_name || ' ' || u.last_name AS user_name,
            o.first_name || ' ' || o.last_name AS officer_name,
            cat.name AS category,
            s.name AS status,
            c.priority
        FROM Complaints c
        JOIN Users u ON c.user_id = u.user_id
        JOIN Officers o ON c.officer_id = o.officer_id
        JOIN Category cat ON c.category_id = cat.category_id
        JOIN Status s ON c.status_id = s.status_id;

BEGIN
    FOR rec IN c_complaints LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Complaint ID: ' || rec.complaint_id ||
            ' | User: ' || rec.user_name ||
            ' | Officer: ' || rec.officer_name ||
            ' | Category: ' || rec.category ||
            ' | Status: ' || rec.status ||
            ' | Priority: ' || rec.priority
        );
    END LOOP;
END;
/
