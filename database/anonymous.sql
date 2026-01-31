SET SERVEROUTPUT ON;
--Insert into LOGIN using register_login
declare
    v_email    login.email%TYPE := '&email';
    v_password login.password%TYPE := '&password';
    v_role     login.role%TYPE := 'user';
begin
    register_login(v_email, v_password, v_role);

end;
/

DECLARE
    v_email    VARCHAR2(100) := '&Enter_Email';
    v_password VARCHAR2(100) := '&Enter_Password';
BEGIN
    user_login(v_email, v_password);
END;
/


--Insert User Details Into USERS Table


DECLARE
    v_fname  VARCHAR2(50) := '&Enter_First_Name';
    v_lname  VARCHAR2(50) := '&Enter_Last_Name';
    v_phone  VARCHAR2(11) := '&Enter_Phone';
    v_email  VARCHAR2(50) := '&Enter_Email';
BEGIN
    register_user_details(v_fname, v_lname, v_phone, v_email);
END;
/

select * from users;

--FILE A NEW COMPLAINT


DECLARE
    v_uid NUMBER := &user_id;
    v_title VARCHAR2(100) := '&title';
    v_desc  VARCHAR2(500) := '&desc';
    v_pri   VARCHAR2(20) := '&priority';
    v_date  DATE := TO_DATE('&incident_date','YYYY-MM-DD');
    v_loc   VARCHAR2(50) := '&location';
BEGIN
    file_complaint(
        v_uid, v_title, v_desc, v_pri, v_date, v_loc
    );
END;
/

select * from officers;

--ASSIGN OFFICER TO COMPLAINT
DECLARE
    v_cid NUMBER := &complaint_id;
    v_oid NUMBER := &officer_id;
BEGIN
    assign_officer_to_complaint(v_cid, v_oid);
    dbms_output.put_line('Officer assigned');
END;
/

--UPDATE COMPLAINT STATUS
DECLARE
    v_cid NUMBER := &complaint_id;
    v_status NUMBER := &status_id;
BEGIN
    update_complaint_status(v_cid, v_status);
END;
/
--SHOW ALL COMPLAINTS OF A USER
DECLARE
    v_uid NUMBER := &user_id;
BEGIN
    show_user_complaints(v_uid);
END;
/

--update complaint status
DECLARE
    v_cid NUMBER := &complaint_id;   
    v_status NUMBER := &status_id;   
BEGIN
    update_complaint_status(v_cid, v_status);
END;
/

