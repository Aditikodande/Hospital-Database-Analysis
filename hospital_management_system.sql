CREATE DATABASE hospital_db;
USE hospital_db;

##block table
CREATE TABLE block (
blockfloor INT NOT NULL,
blockcode INT NOT NULL,
PRIMARY KEY (blockfloor, blockcode)
);
INSERT INTO block VALUES
(1,1),(1,2),(1,3),
(2,1),(2,2),(2,3),
(3,1),(3,2),(3,3),
(4,1),(4,2),(4,3);

##room table

CREATE TABLE room (
roomnumber INT PRIMARY KEY,
roomtype VARCHAR(20) NOT NULL,
blockfloor INT NOT NULL,
blockcode INT NOT NULL,
unavailable CHAR(1) NOT NULL,
FOREIGN KEY (blockfloor, blockcode) REFERENCES block(blockfloor, blockcode)
);
INSERT INTO room VALUES
(101,'Single',1,1,'f'),
(102,'Single',1,1,'f'),
(103,'Single',1,1,'f'),
(111,'Single',1,2,'f'),
(112,'Single',1,2,'t'),
(113,'Single',1,2,'f'),
(121,'Single',1,3,'f'),
(122,'Single',1,3,'f'),
(123,'Single',1,3,'f'),
(201,'Single',2,1,'t'),
(202,'Single',2,1,'f'),
(203,'Single',2,1,'f'),
(211,'Single',2,2,'f'),
(212,'Single',2,2,'f'),
(213,'Single',2,2,'t'),
(221,'Single',2,3,'f'),
(222,'Single',2,3,'f'),
(223,'Single',2,3,'f'),
(301,'Single',3,1,'f'),
(302,'Single',3,1,'t'),
(303,'Single',3,1,'f'),
(311,'Single',3,2,'f'),
(312,'Single',3,2,'f'),
(313,'Single',3,2,'f'),
(321,'Single',3,3,'t'),
(322,'Single',3,3,'f'),
(323,'Single',3,3,'f'),
(401,'Single',4,1,'f'),
(402,'Single',4,1,'t'),
(403,'Single',4,1,'f'),
(411,'Single',4,2,'f'),
(412,'Single',4,2,'f'),
(413,'Single',4,2,'f'),
(421,'Single',4,3,'t'),
(422,'Single',4,3,'f'),
(423,'Single',4,3,'f');

##physician table

CREATE TABLE physician (
employeeid INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
position VARCHAR(50) NOT NULL,
ssn INT UNIQUE NOT NULL
);
INSERT INTO physician VALUES
(1,'John Dorian','Staff Internist',111111111),
(2,'Elliot Reid','Attending Physician',222222222),

(3,'Christopher Turk','Surgical Attending Physician',333333333),
(4,'Percival Cox','Senior Attending Physician',444444444),
(5,'Bob Kelso','Head Chief of Medicine',555555555),
(6,'Todd Quinlan','Surgical Attending Physician',666666666),
(7,'John Wen','Surgical Attending Physician',777777777),
(8,'Keith Dudemeister','MD Resident',888888888),
(9,'Molly Clock','Attending Psychiatrist',999999999);

##nurse table

CREATE TABLE nurse (
employeeid INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
position VARCHAR(50) NOT NULL,
registered CHAR(1) NOT NULL,
ssn INT UNIQUE NOT NULL
);
INSERT INTO nurse VALUES
(101,'Carla Espinosa','Head Nurse','t',111111110),
(102,'Laverne Roberts','Nurse','t',222222220),
(103,'Paul Flowers','Nurse','f',333333330);


##department table
CREATE TABLE department (
department_id INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
head INT NOT NULL,
FOREIGN KEY (head) REFERENCES physician(employeeid)
);
INSERT INTO department VALUES
(1,'General Medicine',4),
(2,'Surgery',7),
(3,'Psychiatry',9);


##affiliated with table

CREATE TABLE affiliated_with (
physician INT,
department INT,
primaryaffiliation CHAR(1),
PRIMARY KEY (physician, department),
FOREIGN KEY (physician) REFERENCES physician(employeeid),
FOREIGN KEY (department) REFERENCES department(department_id)
);

INSERT INTO affiliated_with VALUES
(1,1,'t'),
(2,1,'t'),
(3,1,'f'),
(3,2,'t'),
(4,1,'t'),
(5,1,'t'),
(6,2,'t'),
(7,1,'f'),
(7,2,'t'),
(8,1,'t'),
(9,3,'t');



##patient table

CREATE TABLE patient (
ssn INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
address VARCHAR(100) NOT NULL,
phone VARCHAR(15) NOT NULL,
insuranceid INT NOT NULL,
pcp INT NOT NULL,
FOREIGN KEY (pcp) REFERENCES physician(employeeid)
);
INSERT INTO patient VALUES
(100000001,'John Smith','42 Foobar Lane','555-0256',68476213,1),
(100000002,'Grace Ritchie','37 Snafu Drive','555-0512',36546321,2),
(100000003,'Random J. Patient','101 Omgbbq Street','555-1204',65465421,2),
(100000004,'Dennis Doe','1100 Foobaz Avenue','555-2048',68421879,3);


##appointment table

CREATE TABLE appointment (
appointmentid INT PRIMARY KEY,
patient INT NOT NULL,
prepnurse INT,
physician INT NOT NULL,
start_dt VARCHAR(20) NOT NULL,
end_dt VARCHAR(20) NOT NULL,
examinationroom CHAR(1) NOT NULL,
FOREIGN KEY (patient) REFERENCES patient(ssn),
FOREIGN KEY (prepnurse) REFERENCES nurse(employeeid),
FOREIGN KEY (physician) REFERENCES physician(employeeid)
);
INSERT INTO appointment VALUES

(13216584,100000001,101,1,'24/4/2008','24/4/2008','A'),
(26548913,100000002,101,2,'24/4/2008','24/4/2008','B'),
(36549879,100000001,102,1,'25/4/2008','25/4/2008','A'),
(46846589,100000004,103,4,'25/4/2008','25/4/2008','B'),
(59871321,100000004,NULL,4,'26/4/2008','26/4/2008','C'),
(69879231,100000003,103,2,'26/4/2008','26/4/2008','C'),
(76983231,100000001,NULL,3,'26/4/2008','26/4/2008','C'),
(86213939,100000004,102,9,'27/4/2008','27/4/2008','A'),
(93216548,100000002,101,2,'27/4/2008','27/4/2008','B');


##medication table

CREATE TABLE medication (
code INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
brand VARCHAR(50),
description VARCHAR(255)
);
INSERT INTO medication VALUES
(1,'Procrastin-X',NULL,'N/A'),
(2,'Thesisin','Foo Labs','N/A'),
(3,'Awakin','Bar Laboratories','N/A'),
(4,'Crescavitin','Baz Industries','N/A'),
(5,'Melioraurin','Snafu Pharmaceuticals','N/A');



##prescribes table
CREATE TABLE prescribes (
physician INT NOT NULL,
patient INT NOT NULL,
medication INT NOT NULL,
date VARCHAR(20) NOT NULL,
appointment INT,
dose INT NOT NULL,
FOREIGN KEY (physician) REFERENCES physician(employeeid),
FOREIGN KEY (patient) REFERENCES patient(ssn),
FOREIGN KEY (medication) REFERENCES medication(code),
FOREIGN KEY (appointment) REFERENCES appointment(appointmentid)
);
INSERT INTO prescribes VALUES
(1,100000001,1,'24/4/2008',13216584,5),
(9,100000004,2,'27/4/2008',86213939,10),
(9,100000004,2,'30/4/2008',NULL,5);


##procedures table

CREATE TABLE procedures (
code INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
cost INT NOT NULL
);
INSERT INTO procedures VALUES
(1,'Reverse Rhinopodoplasty',1500),
(2,'Obtuse Pyloric Recombobulation',3750),
(3,'Folded Demiophtalmectomy',4500),
(4,'Complete Walletectomy',10000),
(5,'Obfuscated Dermogastrotomy',4899),
(6,'Reversible Pancreomyoplasty',5600),
(7,'Follicular Demiectomy',25);


##trained in table

CREATE TABLE trained_in (
physician INT NOT NULL,
treatment INT NOT NULL,
certificationdate VARCHAR(20) NOT NULL,
certificationexpires VARCHAR(20) NOT NULL,
PRIMARY KEY (physician, treatment),
FOREIGN KEY (physician) REFERENCES physician(employeeid),
FOREIGN KEY (treatment) REFERENCES procedures(code)
);
INSERT INTO trained_in VALUES
(3,1,'1/1/2008','31/12/2008'),
(3,2,'1/1/2008','31/12/2008'),
(3,5,'1/1/2008','31/12/2008'),
(3,6,'1/1/2008','31/12/2008'),
(3,7,'1/1/2008','31/12/2008'),
(6,2,'1/1/2008','31/12/2008'),
(6,5,'1/1/2007','31/12/2007'),
(6,6,'1/1/2008','31/12/2008'),
(7,1,'1/1/2008','31/12/2008'),
(7,2,'1/1/2008','31/12/2008'),
(7,3,'1/1/2008','31/12/2008'),
(7,4,'1/1/2008','31/12/2008'),
(7,5,'1/1/2008','31/12/2008'),
(7,6,'1/1/2008','31/12/2008'),
(7,7,'1/1/2008','31/12/2008');


##stay table
CREATE TABLE stay (

stayid INT PRIMARY KEY,
patient INT NOT NULL,
roomnumber INT NOT NULL,
start_time VARCHAR(20) NOT NULL,
end_time VARCHAR(20) NOT NULL,
FOREIGN KEY (patient) REFERENCES patient(ssn),
FOREIGN KEY (roomnumber) REFERENCES room(roomnumber)
);
INSERT INTO stay VALUES
(3215,100000001,111,'1/5/2008','4/5/2008'),
(3216,100000003,123,'3/5/2008','14/5/2008'),
(3217,100000004,112,'2/5/2008','3/5/2008');



##on call table
CREATE TABLE on_call (
nurse INT NOT NULL,
blockfloor INT NOT NULL,
blockcode INT NOT NULL,
oncall VARCHAR(20) NOT NULL,
oncallend VARCHAR(20) NOT NULL,
PRIMARY KEY (nurse, blockfloor, blockcode, oncall),
FOREIGN KEY (nurse) REFERENCES nurse(employeeid),
FOREIGN KEY (blockfloor, blockcode) REFERENCES block(blockfloor, blockcode)
);
INSERT INTO on_call VALUES
(101,1,1,'4/11/2008','4/11/2008'),
(101,1,2,'4/11/2008','4/11/2008'),
(102,1,3,'4/11/2008','4/11/2008'),
(103,1,1,'4/11/2008','4/11/2008'),
(103,1,2,'4/11/2008','4/11/2008'),
(103,1,3,'4/11/2008','4/11/2008');



##undergoes table
CREATE TABLE undergoes (
patient INT NOT NULL,
procedure_id INT NOT NULL,
stay INT NOT NULL,
date VARCHAR(20) NOT NULL,
physicianassist INT NOT NULL,
ingnurse INT,
FOREIGN KEY (patient) REFERENCES patient(ssn),
FOREIGN KEY (procedure_id) REFERENCES procedures(code),
FOREIGN KEY (stay) REFERENCES stay(stayid),
FOREIGN KEY (physicianassist) REFERENCES physician(employeeid),

FOREIGN KEY (ingnurse) REFERENCES nurse(employeeid)
);
INSERT INTO undergoes VALUES
(100000001,6,3215,'2/5/2008',3,101),
(100000001,2,3215,'3/5/2008',7,101),
(100000004,1,3217,'7/5/2008',3,102),
(100000004,5,3217,'9/5/2008',6,NULL),
(100000001,7,3217,'10/5/2008',7,101),
(100000004,4,3217,'13/5/2008',3,103);


##1)Write a query in SQL to obtain the name of the physicians with department who are yet to be affiliated
SELECT 
    p.name AS physician_name,
    d.name AS department_name
FROM physician p
JOIN department d
    ON p.employeeid = d.head
LEFT JOIN affiliated_with a
    ON p.employeeid = a.physician
WHERE a.physician IS NULL;

select * from physician;
select * from department;
select * from affiliated_with;

##2)Write a query in SQL to obtain the name of the patients with their physicians by whom
## they got their preliminary treatment
SELECT 
    pat.name AS patient_name,
    phy.name AS physician_name
FROM patient pat
JOIN physician phy
    ON pat.pcp = phy.employeeid;

select * from patient;
select * from physician;

##3)Write a query in SQL to find the name of the patients and the number of physicians they have 
## taken appointment
SELECT 
    p.name AS patient_name,
    COUNT(DISTINCT a.physician) AS number_of_physicians
FROM patient p
JOIN appointment a
    ON p.ssn = a.patient
GROUP BY p.name;

##4)Write a query in SQL to count number of unique patients who got an appointment for examination room C
SELECT COUNT(DISTINCT patient) AS unique_patient_count
FROM appointment
WHERE examinationroom = 'C';

##5)Write a query in SQL to find the name of the patients and the number of the room 
## where they have to go for their treatment
SELECT 
    p.name AS patient_name,
    COUNT(DISTINCT a.examinationroom) AS number_of_rooms
FROM patient p
JOIN appointment a
    ON p.ssn = a.patient
GROUP BY p.name;

select * from patient;
select * from appointment;

##6)Write a query in SQL to find the name of the nurses and the room scheduled, 
## where they will assist the physicians.
SELECT 
    n.name AS nurse_name,
    s.roomnumber AS room_scheduled
FROM nurse n
JOIN undergoes u
    ON n.employeeid = u.ingnurse
JOIN stay s
    ON u.stay = s.stayid;

##7)Write a query in SQL to find the name of the patients who taken the appointment on the 25th of April 
## at 10 am, and also display their physician, assisting nurses and room no.
SELECT 
    pat.name AS patient_name,
    phy.name AS physician_name,
    n.name AS assisting_nurse,
    a.examinationroom AS room_no
FROM appointment a
JOIN patient pat
    ON a.patient = pat.ssn
JOIN physician phy
    ON a.physician = phy.employeeid
LEFT JOIN nurse n
    ON a.prepnurse = n.employeeid
WHERE a.start_dt = '25/4/2008';

##8)Write a query in SQL to find the name of patients and their physicians who does not require any assistance of a nurse
SELECT 
    p.name AS patient_name,
    ph.name AS physician_name
FROM appointment a
JOIN patient p
    ON a.patient = p.ssn
JOIN physician ph
    ON a.physician = ph.employeeid
WHERE a.prepnurse IS NULL;


##9)Write a query in SQL to find the name of the patients, their treating physicians and medication
SELECT 
    pat.name AS patient_name,
    phy.name AS physician_name,
    m.name AS medication_name
FROM prescribes pr
JOIN patient pat
    ON pr.patient = pat.ssn
JOIN physician phy
    ON pr.physician = phy.employeeid
JOIN medication m
    ON pr.medication = m.code;

##10)Write a query in SQL to find the name of the patients who taken an advanced appointment, and also display their physicians and medication
SELECT 
    pat.name AS patient_name,
    phy.name AS physician_name,
    m.name AS medication_name
FROM prescribes pr
JOIN patient pat
    ON pr.patient = pat.ssn
JOIN physician phy
    ON pr.physician = phy.employeeid
JOIN medication m
    ON pr.medication = m.code
WHERE pr.appointment IS NOT NULL;


##11)Write a query in SQL to count the number of available rooms for each block in each floor
SELECT 
    blockfloor,
    blockcode,
    COUNT(*) AS available_rooms
FROM room
WHERE unavailable = 'f'
GROUP BY blockfloor, blockcode
ORDER BY blockfloor, blockcode;


##12)Write a query in SQL to find out the floor where the minimum no of rooms are available
SELECT blockfloor
FROM room
WHERE unavailable = 'f'
GROUP BY blockfloor
HAVING COUNT(*) = (
    SELECT MIN(room_count)
    FROM (
        SELECT COUNT(*) AS room_count
        FROM room
        WHERE unavailable = 'f'
        GROUP BY blockfloor
    ) AS t
);

##13)Write a query in SQL to obtain the name of the patients, their block, floor, and room number where they are admitted
SELECT 
    p.name AS patient_name,
    r.blockcode AS block,
    r.blockfloor AS floor,
    r.roomnumber AS room_number
FROM patient p
JOIN stay s
    ON p.ssn = s.patient
JOIN room r
    ON s.roomnumber = r.roomnumber;


##14)Write a query in SQL to obtain the name and position of all physicians who completed a medical procedure with certification after the date of expiration of their certificate.
SELECT DISTINCT
    p.name AS physician_name, 
    p.position
FROM physician p
JOIN undergoes u
    ON p.employeeid = u.physicianassist
JOIN trained_in t
    ON p.employeeid = t.physician
   AND u.procedure_id = t.treatment
WHERE STR_TO_DATE(u.date, '%d/%m/%Y')
    > STR_TO_DATE(t.certificationexpires, '%d/%m/%Y');
    
##15)Write a query in SQL to obtain the name of all those physicians who completed a medical procedure with certification after the date of expiration of their certificate, their position, procedure they have done, date of procedure, name of the patient on which the procedure had been applied and the date when the certification expired.
SELECT 
    ph.name AS physician_name,
    ph.position,
    pr.name AS procedure_name,
    u.date AS procedure_date,
    pa.name AS patient_name,
    t.certificationexpires AS certification_expiry_date
FROM undergoes u
JOIN physician ph
    ON u.physicianassist = ph.employeeid
JOIN trained_in t
    ON ph.employeeid = t.physician
   AND u.procedure_id = t.treatment
JOIN procedures pr
    ON u.procedure_id = pr.code
JOIN patient pa
    ON u.patient = pa.ssn
WHERE STR_TO_DATE(u.date, '%d/%m/%Y') >
      STR_TO_DATE(t.certificationexpires, '%d/%m/%Y');


select * from undergoes;
select * from patient;
select * from room;
select * from physician;
select * from nurse;
select * from appointment;





