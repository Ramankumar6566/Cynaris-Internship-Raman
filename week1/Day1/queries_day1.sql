
--#Write 10 SELECT queries on a sample sales database


# Query 1: Display all records
SELECT * FROM Student_information;

# Query 2: Display specific columns
SELECT name, email FROM Student_information;

# Query 3: Display records with a specific condition
SELECT * FROM Student_information WHERE course = 'B.Tech';

# Query 4: Display unique cities
SELECT DISTINCT city FROM Student_information;

# Query 5: Find student with ID 1005
SELECT * FROM Student_information WHERE student_id = 1005;

# Query 6: Find students from selected cities.
SELECT * FROM student_information WHERE City IN ('Delhi', 'Mumbai', 'Pune');

# Query 7: Count students city-wise.
SELECT City, COUNT(*) AS Total_Students FROM student_information GROUP BY City;

# Query 8: Count total students.
SELECT COUNT(*) FROM student_information;

# Query 9: Sort student names alphabetically.
SELECT * FROM student_information ORDER BY Student_Name ASC;

# Query 10: Find names starting with A.
SELECT * FROM student_information WHERE Student_Name LIKE 'A%';



--Use WHERE with AND, OR, NOT operators

# Query 1: AND Operator
SELECT *
FROM student_information
WHERE City = 'Bengaluru'
AND Student_ID = 1001;

# Query 2: AND Operator
SELECT *
FROM student_information
WHERE City = 'Delhi'
AND Student_Name = 'Neha Gupta';

# Query 3: OR Operator
SELECT *
FROM student_information
WHERE City = 'Bengaluru'
OR City = 'Mumbai';

# Query 4: NOT Operator
SELECT *
FROM student_information
WHERE NOT City = 'Bengaluru';


--Apply LIKE, IN, BETWEEN, IS NULL operators

# Query 1: Find students whose names start with 'A'.
SELECT *
FROM student_information
WHERE Student_Name LIKE 'A%';

# Query 2: Find students whose names end with 'a'.
SELECT *
FROM student_information
WHERE Student_Name LIKE '%a';

# Query 3: Find students from Bengaluru, Delhi and Mumbai.
SELECT *
FROM student_information
WHERE City IN ('Bengaluru', 'Delhi', 'Mumbai');

# Query 4: Find students whose IDs are 1001, 1005 or 1010.
SELECT *
FROM student_information
WHERE Student_ID IN (1001, 1005, 1010);

# Query 5: Find students whose IDs are between 1005 and 1010.
SELECT *
FROM student_information
WHERE Student_ID BETWEEN 1005 AND 1010;

# Query 6: Find students whose IDs are between 1011 and 1020.
SELECT *
FROM student_information
WHERE Student_ID BETWEEN 1011 AND 1020;

# Query 7: Insert a student with a missing email.
INSERT INTO student_information
(Student_ID, Student_Name, Email, Phone, City)
VALUES
(1021, 'Aman Kumar', NULL, '9876543230', 'Patna');

# Query 8: Find students with NULL email.
SELECT *
FROM student_information
WHERE Email IS NULL;

# Query 9: Find students whose email is NOT NULL.
SELECT *
FROM student_information
WHERE Email IS NOT NULL;

