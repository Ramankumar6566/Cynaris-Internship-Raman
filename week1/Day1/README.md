# Week 1 - Day 1: SQL Fundamentals

## Project Overview

This project covers SQL Fundamentals using SQLite. It focuses on retrieving, filtering, sorting, and analyzing data using SQL queries.

**Learning Platform:** Cynaris Learning  
**Week:** 1  
**Day:** 1  
**Topic:** SQL Fundamentals – SELECT, FROM, WHERE  
**Database:** SQLite  
**Table Name:** `student_information`

## 1. Learning Objectives

- Understand SQL SELECT and FROM statements.
- Retrieve specific columns and records.
- Filter data using WHERE conditions.
- Apply AND, OR, and NOT operators.
- Understand LIKE, IN, BETWEEN, and IS NULL.
- Export SQL query results into CSV format.
- Learn Git and GitHub workflow.

## 2. Database Structure

Table Name: `student_information`

| Column Name | Data Type | Description |
|---|---|---|
| Student_ID | INT | Unique student ID |
| Student_Name | VARCHAR(100) | Student full name |
| Email | VARCHAR(100) | Student email address |
| Phone | VARCHAR(15) | Student contact number |
| City | VARCHAR(50) | Student city |

**Total Records:** 20 initial student records.

## 3. SQL Queries and Explanations

### Task 1: Basic SELECT Queries

**Query 1: Display all records**

```sql
SELECT * FROM student_information;
```

Explanation: Retrieves all columns and records from the student_information table.

**Query 2: Display specific columns**

```sql
SELECT Student_Name, City
FROM student_information;
```

Explanation: Retrieves only student names and their cities.

**Query 3: Filter students by city**

```sql
SELECT *
FROM student_information
WHERE City = 'Bengaluru';
```

Explanation: Displays students who belong to Bengaluru.

**Query 4: Find a student using ID**

```sql
SELECT *
FROM student_information
WHERE Student_ID = 1005;
```

Explanation: Retrieves the student record whose ID is 1005.

**Query 5: Sort students alphabetically**

```sql
SELECT *
FROM student_information
ORDER BY Student_Name ASC;
```

Explanation: Sorts student names in ascending alphabetical order.

**Query 6: Find unique cities**

```sql
SELECT DISTINCT City
FROM student_information;
```

Explanation: Displays unique city names without duplicates.

**Query 7: Count total students**

```sql
SELECT COUNT(*) AS Total_Students
FROM student_information;
```

Explanation: Counts the total number of student records.

**Query 8: Find names starting with A**

```sql
SELECT *
FROM student_information
WHERE Student_Name LIKE 'A%';
```

Explanation: Finds students whose names start with the letter A.

**Query 9: Find students from selected cities**

```sql
SELECT *
FROM student_information
WHERE City IN ('Delhi', 'Mumbai', 'Pune');
```

Explanation: Retrieves students from Delhi, Mumbai, or Pune.

**Query 10: Count students city-wise**

```sql
SELECT City, COUNT(*) AS Total_Students
FROM student_information
GROUP BY City;
```

Explanation: Groups students by city and counts the students in each city.

### Task 2: WHERE with AND, OR, NOT

**Query 11: AND Operator**

```sql
SELECT *
FROM student_information
WHERE City = 'Bengaluru'
AND Student_ID = 1001;
```

Explanation: Both conditions must be true.

**Query 12: AND Operator**

```sql
SELECT *
FROM student_information
WHERE City = 'Delhi'
AND Student_Name = 'Neha Gupta';
```

Explanation: Finds a student who belongs to Delhi and whose name is Neha Gupta.

**Query 13: OR Operator**

```sql
SELECT *
FROM student_information
WHERE City = 'Bengaluru'
OR City = 'Mumbai';
```

Explanation: Finds students from Bengaluru or Mumbai.

**Query 14: OR Operator**

```sql
SELECT *
FROM student_information
WHERE Student_ID = 1002
OR Student_ID = 1005;
```

Explanation: Retrieves students with ID 1002 or 1005.

**Query 15: NOT Operator**

```sql
SELECT *
FROM student_information
WHERE NOT City = 'Bengaluru';
```

Explanation: Displays all students except those from Bengaluru.

### Task 3: LIKE, IN, BETWEEN, IS NULL

**Query 16: LIKE Operator**

```sql
SELECT *
FROM student_information
WHERE Student_Name LIKE 'A%';
```

Explanation: Finds student names starting with A.

**Query 17: IN Operator**

```sql
SELECT *
FROM student_information
WHERE City IN ('Bengaluru', 'Delhi', 'Mumbai');
```

Explanation: Finds students from the specified cities.

**Query 18: BETWEEN Operator**

```sql
SELECT *
FROM student_information
WHERE Student_ID BETWEEN 1005 AND 1010;
```

Explanation: Finds student IDs between 1005 and 1010, including both limits.

**Query 19: IS NULL Operator**

```sql
SELECT *
FROM student_information
WHERE Email IS NULL;
```

Explanation: Finds students whose email address is missing.

Note: This query returns a result only after inserting a student with a NULL email.

**Query 20: IS NOT NULL Operator**

```sql
SELECT *
FROM student_information
WHERE Email IS NOT NULL;
```

Explanation: Finds students who have an email address.

## 4. CSV Export

One SQL result set was exported into CSV format using DB Browser for SQLite.

**SQL Query:**

```sql
SELECT Student_ID, Student_Name, City
FROM student_information;
```

**CSV File Name:** `student_details.csv`

### CSV Export Steps

1. Open DB Browser for SQLite.
2. Open the project database.
3. Select the Execute SQL tab.
4. Write and execute the SQL query.
5. Right-click the query result.
6. Select Export to CSV.
7. Save the file as student_details.csv.

## 5. Git and GitHub Workflow

### Step 1: Check Git Status

```bash
git status
```

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-1-day-1
```

### Step 3: Add Project Files

```bash
git add .
```

### Step 4: Commit Changes

```bash
git commit -m "feat: sql-fundamentals week-1-day-1 complete"
```

### Step 5: Push to GitHub

```bash
git push origin feature/week-1-day-1
```

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select the base branch: main.
5. Select the compare branch: feature/week-1-day-1.
6. Click Create Pull Request.
7. Add the PR title and description.

## 6. Pull Request Details

**PR Title:**

Week 1 Day 1 - SQL Fundamentals: SELECT, FROM, WHERE

**PR Description:**

### Overview
Completed Week 1 Day 1 SQL Fundamentals practical tasks using SQLite.

### Tasks Completed
- Created and used the student_information table.
- Practiced 10 basic SELECT queries.
- Applied WHERE with AND, OR, and NOT operators.
- Practiced LIKE, IN, BETWEEN, IS NULL, and IS NOT NULL.
- Exported query results into CSV format.
- Organized SQL queries and documentation.

### Deliverables
- queries_day1.sql
- README.md
- student_details.csv

### Learning Outcome
Learned how to retrieve, filter, sort, and analyze student information using SQL. Also practiced exporting data and managing project files using Git and GitHub.

**Status:** Ready for Review

## 7. Conclusion

This project helped me understand the fundamentals of SQL and practical data filtering techniques. I also learned how to export query results into CSV and use GitHub for version control and project submission.

**Week 1 Day 1: SQL Fundamentals – Completed.**