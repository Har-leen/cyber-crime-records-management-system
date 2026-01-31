insert into Login(email, password, role) values ('harleen@gmail.com','user123','user');

INSERT INTO Login (email, password, role)
VALUES ('riya@gmail.com', 'user456', 'user');

INSERT INTO Login (email, password, role)
VALUES ('officer1shruti@police.gov', 'officer123', 'officer');

INSERT INTO Login (email, password, role)
VALUES ('officer2mahika@police.gov', 'officer456', 'officer');

INSERT INTO Login (email, password, role)
VALUES ('admin@cyber.com', 'admin123', 'admin');

select * from login;

-- USERS

INSERT INTO Users (first_name, last_name, phone_no, email, login_id)
VALUES ('Harleen', 'Kaur', '9876543210', 'user1@gmail.com', 2);

INSERT INTO Users (first_name, last_name, phone_no, email, login_id)
VALUES ('Riya', 'Bisht', '9123456780', 'user2@gmail.com', 3);

select * from users;

--Addresses

INSERT INTO Addresses (user_id, house_no, street, city)
VALUES (1, '101A', 'Green Park', 'Delhi');

INSERT INTO Addresses (user_id, house_no, street, city)
VALUES (2, '22B', 'Model Town', 'Mumbai');

select * from addresses;

-- Officers
select * from Officers;
INSERT INTO Officers (first_name, last_name, rank, station, phone_no, email, login_id)
VALUES ('Raj', 'Verma', 'Inspector', 'Cyber Cell Delhi', '7823456789', 'officer1@police.gov', 4);

INSERT INTO Officers (first_name, last_name, rank, station, phone_no, email, login_id)
VALUES ('Simran', 'Singh', 'Sub Inspector', 'Cyber Cell Mumbai', '9934567812', 'officer2@police.gov', 5);

-- Category
INSERT INTO Category (name) VALUES ('Cyberbullying');
INSERT INTO Category (name) VALUES ('Online Fraud');
INSERT INTO Category (name) VALUES ('Identity Theft');
INSERT INTO Category (name) VALUES ('Hacking');
INSERT INTO Category (name) VALUES ('Data Breach');

select * from category;

-- Status
INSERT INTO Status (name) VALUES ('Pending');
INSERT INTO Status (name) VALUES ('Under Investigation');
INSERT INTO Status (name) VALUES ('Resolved');

select * from Status;

-- Complaints

------------------------------
INSERT INTO Complaints (user_id, officer_id, category_id, status_id, 
                        title, description, priority, incident_date, location)
VALUES (1, 1, 2, 1,
        'UPI Fraud', 
        'User reported losing ₹5000 via fake UPI link.',
        'High',
        TO_DATE('2025-11-02','YYYY-MM-DD'),
        'Delhi');

INSERT INTO Complaints (user_id, officer_id, category_id, status_id, 
                        title, description, priority, incident_date, location)
VALUES (2, 2, 1, 1,
        'Cyberbullying on Instagram',
        'Offensive messages and threats received.',
        'Medium',
        TO_DATE('2024-10-28','YYYY-MM-DD'),
        'Mumbai');

select * from complaints;

--Complaint_log

INSERT INTO Complaint_Log (complaint_id, action)
VALUES (2, 'Complaint filed by user');

INSERT INTO Complaint_Log (complaint_id, action)
VALUES (2, 'Officer assigned: Inspector Raj Verma');

INSERT INTO Complaint_Log (complaint_id, action)
VALUES (3, 'Complaint filed by user');

INSERT INTO Complaint_Log (complaint_id, action)
VALUES (3, 'Officer assigned: Sub Inspector Simran Singh');



SELECT * FROM Complaints;
SELECT * FROM Users;
SELECT * FROM Officers;
SELECT * FROM Complaint_Log;


