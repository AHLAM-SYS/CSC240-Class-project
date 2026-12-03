CREATE TABLE Parents (
parent_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50),
last_name VARCHAR(50),
phone VARCHAR(20),
email VARCHAR(100)
);

CREATE TABLE Children (
child_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50),
last_name VARCHAR(50),
date_of_birth DATE,
gender VARCHAR(20),
allergies VARCHAR(200),
medications VARCHAR(200)
);

CREATE TABLE Teachers (
teacher_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50),
last_name VARCHAR(50),
phone VARCHAR(20),
email VARCHAR(100)
);

CREATE TABLE Classes (
class_id INT PRIMARY KEY AUTO_INCREMENT,
class_name VARCHAR(100),
teacher_id INT,
FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
);

CREATE TABLE Child_Parent (
child_id INT,
parent_id INT,
PRIMARY KEY (child_id, parent_id),
FOREIGN KEY (child_id) REFERENCES Children(child_id),
FOREIGN KEY (parent_id) REFERENCES Parents(parent_id)
);

CREATE TABLE Child_Class (
child_id INT,
class_id INT,
PRIMARY KEY (child_id, class_id),
FOREIGN KEY (child_id) REFERENCES Children(child_id),
FOREIGN KEY (class_id) REFERENCES Classes(class_id)
);

CREATE TABLE Attendance (
attendance_id INT PRIMARY KEY AUTO_INCREMENT,
child_id INT,
attendance_date DATE,
status VARCHAR(20),
FOREIGN KEY (child_id) REFERENCES Children(child_id)
);

CREATE TABLE Incidents (
incident_id INT PRIMARY KEY AUTO_INCREMENT,
child_id INT,
incident_date DATE,
description VARCHAR(500),
FOREIGN KEY (child_id) REFERENCES Children(child_id)
);


CREATE TABLE Activities (
activity_id INT PRIMARY KEY AUTO_INCREMENT,
child_id INT,
activity_date DATE,
description VARCHAR(500),
FOREIGN KEY (child_id) REFERENCES Children(child_id)
);


INSERT INTO Parents (first_name, last_name, phone, email)
VALUES
('Ahmed', 'Ali', '555-1001', 'ahmed@example.com'),
('Sara', 'Hassan', '555-1002', 'sara@example.com'),
('Mohamed', 'Omar', '555-1003', 'mohamed@example.com');

INSERT INTO Children (first_name, last_name, date_of_birth, gender, allergies, medications)
VALUES
('Amina', 'Ahmed', '2022-05-10', 'Female', 'None', 'None'),
('Yusuf', 'Hassan', '2021-08-15', 'Male', 'Peanuts', 'None'),
('Lina', 'Omar', '2022-01-20', 'Female', 'None', 'None');

INSERT INTO Teachers (first_name, last_name, phone, email)
VALUES
('Maria', 'Smith', '555-2001', 'maria@example.com'),
('John', 'Brown', '555-2002', 'john@example.com');

INSERT INTO Classes (class_name, teacher_id)
VALUES
('Toddlers', 1),
('Preschool', 2);

INSERT INTO Child_Parent (child_id, parent_id)
VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO Child_Class (child_id, class_id)
VALUES
(1, 1),
(2, 2),
(3, 1);

INSERT INTO Activities (child_id, activity_date, description)
VALUES
(1, '2026-11-02', 'Outdoor play'),
(2, '2026-11-03', 'Art activity'),
(3, '2026-11-04', 'Story time');

INSERT INTO Incidents (child_id, incident_date, description)
VALUES
(1, '2026-11-05', 'Minor fall during outdoor play'),
(2, '2026-11-06', 'Child had a small scratch'),
(3, '2026-11-07', 'No injury, reported minor disagreement');

INSERT INTO Attendance (child_id, attendance_date, status)
VALUES
(1, '2026-11-03', 'Present'),
(2, '2026-11-03', 'Absent'),
(3, '2026-11-03', 'Present');
