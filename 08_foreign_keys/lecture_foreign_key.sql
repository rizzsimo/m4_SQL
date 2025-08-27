
-- Creating Students
DROP TABLE IF EXISTS students CASCADE;
CREATE TABLE students (
  student_id SERIAL PRIMARY KEY,
  student_name VARCHAR(255) NOT NULL,
  email TEXT UNIQUE
);

-- Creating Enrolments
DROP TABLE IF EXISTS enrolments;
CREATE TABLE enrolments (
  enrolment_id SERIAL PRIMARY KEY,
  seminar_name VARCHAR(255),
  student_id INT
);

-- Adding Foreign Key to Enrolments
ALTER TABLE enrolments
ADD FOREIGN KEY (student_id) REFERENCES students(student_id);


-- Adding Values
INSERT INTO students (student_name, email)
VALUES 
('Anna', 'anna@gmail.com')
,('Joseph', 'joseph@gmail.com')
,('Scally', 'scally@gmail.com')
,('Liam', 'liam@gmail.com')
,('Elif', 'elif@gmail.com');

INSERT INTO enrolments (seminar_name, student_id)
VALUES 
('science', 2)
,('history', 1)
,('ethics', 2)
,('politics', 1)
,('art', 5)
,('engineering', 4);


-- Tests
SELECT * FROM students;

DROP TABLE students;

UPDATE students
SET student_id = 6
WHERE student_name = 'Anna';


INSERT INTO enrolments (seminar_name, student_id)
VALUES ('sport', 8)