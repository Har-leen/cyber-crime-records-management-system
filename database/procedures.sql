--file complaint
CREATE OR REPLACE PROCEDURE file_complaint(
    p_user_id      IN NUMBER,
    p_title        IN VARCHAR2,
    p_description  IN CLOB,
    p_priority     IN VARCHAR2,
    p_incident_date IN DATE,
    p_location     IN VARCHAR2
)
AS
    v_category_id NUMBER := 1;        
    v_status_id   NUMBER := 1;        
    v_officer_id  NUMBER := 1;        
    v_complaint_id NUMBER;
BEGIN
    INSERT INTO complaints(
        user_id, officer_id, category_id, status_id,
        title, description, priority, incident_date, location
    )
    VALUES (
        p_user_id, v_officer_id, v_category_id, v_status_id,
        p_title, p_description, p_priority, p_incident_date, p_location
    );
    SELECT MAX(complaint_id) INTO v_complaint_id FROM complaints;



    DBMS_OUTPUT.PUT_LINE('Complaint filed successfully. Complaint number : ' || v_complaint_id);
END;
/


--update complaint status
create or replace procedure update_complaint_status
(
    p_complaint_id in number,
    p_status_id in number
)
as
BEGIN
    update complaints set status_id = p_status_id
    where complaint_id = p_complaint_id;
end;

--assigning officer
create or replace procedure assign_officer_to_complaint
(
    p_complaint_id in number,
    p_officer_id in number
)
as
BEGIN
    update complaints set officer_id = p_officer_id
    where complaint_id = p_complaint_id;
end;

--registraion
create or replace procedure register_login
(
    l_email in login.email%type ,
    l_password in login.password%type ,
    l_role in login.role%type
)
as
begin
    insert into login(email,password,role) values (l_email,l_password,l_role);
    dbms_output.put_line('Registered');
end;

--filling users table
CREATE OR REPLACE PROCEDURE register_user_details (
    p_firstname IN USERS.first_name%TYPE,
    p_lastname  IN USERS.last_name%TYPE,
    p_phone     IN USERS.phone_no%TYPE,
    p_email     IN USERS.email%TYPE
)
AS
    v_userid NUMBER;
    v_loginid NUMBER;
BEGIN

    SELECT MAX(login_id)
    INTO v_loginid
    FROM login;

    INSERT INTO Users (first_name, last_name, phone_no, email, login_id)
    VALUES (p_firstname, p_lastname, p_phone, p_email, v_loginid) RETURNING user_id INTO v_userid;

    DBMS_OUTPUT.PUT_LINE('User registered successfully! User linked to user ID: ' || v_userid);

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error registering user: ' || SQLERRM);
END;
/


--user login
CREATE OR REPLACE PROCEDURE user_login (
    p_email IN VARCHAR2,
    p_password IN VARCHAR2
)
AS
    v_role     LOGIN.role%TYPE;
    v_user_id  USERS.user_id%TYPE;
BEGIN
    -- Step 1: Check Login Credentials
    SELECT role 
    INTO v_role 
    FROM Login 
    WHERE email = p_email AND password = p_password;

    -- Step 2: If role = user, fetch user_id
    IF v_role = 'user' THEN
        SELECT user_id 
        INTO v_user_id 
        FROM Users 
        WHERE email = p_email;

        DBMS_OUTPUT.PUT_LINE('Login Successful as USER');
        DBMS_OUTPUT.PUT_LINE('User ID: ' || v_user_id);
        DBMS_OUTPUT.PUT_LINE('Your Complaints:');

        -- Step 3: Show the user's complaints using your cursor procedure
        show_user_complaints(v_user_id);

    ELSIF v_role = 'officer' THEN
        DBMS_OUTPUT.PUT_LINE('Login Successful as OFFICER');
        DBMS_OUTPUT.PUT_LINE('Use show_officer_cases(officer_id) to view assigned cases.');

    ELSE
        DBMS_OUTPUT.PUT_LINE('Login Successful as ADMIN');
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Invalid Email or Password.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
