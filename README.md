<div align="center">

# CRM for Training Institute
### MySQL Database Management System

A relational database project designed to manage the student enquiry-to-admission journey of a training institute.

![MySQL](https://img.shields.io/badge/Database-MySQL%208.0%2B-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-blue)
![Project](https://img.shields.io/badge/Project-Academic%20%7C%20Portfolio-informational)

</div>

---

## 📌 Project Overview

Training institutes receive enquiries from students through different channels. Managing leads, counselor follow-ups, course details, admissions, batch allocation, and fee payments separately can lead to duplicated records and difficulty tracking student progress.

**CRM for Training Institute** provides a structured MySQL database to organize these activities in one relational system. It tracks a student lead from the initial enquiry through follow-ups, admission, enrollment, and fee payment.

> **Project type:** SQL / Relational Database  
> **Database:** MySQL 8.0+  
> **Data:** Fictional sample records for academic demonstration

## 🎯 Objectives

- Maintain student enquiry and lead details.
- Assign leads to counselors and track follow-up activities.
- Store course and batch information.
- Manage admissions and student enrollments.
- Record fee payments and monitor pending balances.
- Track lead conversion.
- Generate operational reports for institute management.

## 🧩 Main Modules

| Module | Purpose |
|---|---|
| Student Leads | Stores student enquiry details and lead status/source. |
| Counselors | Maintains counselor information and lead ownership. |
| Courses | Stores courses offered by the institute. |
| Batches | Maintains batch schedules and course relationships. |
| Follow-ups | Records counselor interactions and next follow-up dates. |
| Admissions | Stores admission details for converted leads. |
| Student Enrollments | Connects admitted students with courses and batches. |
| Fee Payments | Records payment amounts, dates, and payment status. |
| Lead Conversions | Tracks successful lead conversion information. |

## 🗂️ Database Design

The project contains **9 relational tables**:

1. `counselors`
2. `courses`
3. `batches`
4. `student_leads`
5. `follow_ups`
6. `admissions`
7. `student_enrollments`
8. `fee_payments`
9. `lead_conversions`

### Entity Relationship Diagram

The ER diagram illustrates the database entities and their relationships.

![CRM Entity Relationship Diagram](diagrams/CRM_ER_Diagram.png)

## 📸 MySQL Workbench Screenshots

Add your own MySQL Workbench screenshots to the `screenshots/` folder using the filenames below. GitHub will display them here after you upload the images.

### 1. Database schema and tables

![Database schema and tables](screenshots/database-tables.png)

### 2. Sample student lead records

![Student lead records](screenshots/student-leads.png)

### 3. Course and counselor records

![Course records](screenshots/courses.png)

![Counselors records](screenshots/counselors.png)


### 4. Query and report output

![SQL query and report output](screenshots/report-output.png)

> **Note:** These are image placeholders. Create a `screenshots` folder in your repository and save your actual screenshots with the exact filenames shown above. Until you add them, GitHub will show broken-image placeholders.

## 📊 SQL Concepts Demonstrated

- Database and table creation
- Primary keys and foreign keys
- `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, and `ENUM` constraints
- `INSERT`, `SELECT`, `UPDATE`, and `DELETE`
- Filtering, sorting, and distinct values
- Aggregate functions such as `COUNT`, `SUM`, and `AVG`
- `GROUP BY` and `HAVING`
- String and date functions
- Conditional logic using `CASE`
- `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and self joins
- Subqueries
- Views
- Stored procedures
- Triggers
- Transactions using `COMMIT` and `ROLLBACK`
- Indexes and query-plan inspection using `EXPLAIN`

## 📈 Business Reports

The project includes SQL report queries for:

1. **Daily enquiries** – count of student enquiries received by date.
2. **Counselor performance** – leads assigned and handled by each counselor.
3. **Lead conversion percentage** – measure of how effectively enquiries become admissions.
4. **Pending fee report** – identify balances that are still due.
5. **Course-wise enrollment** – view enrollment totals for each course.

## 🛠️ Project Folder Structure

```text
CRM_Training_Institute_Project/
│
├── README.md
├── CRM_Training_Institute_Documentation.docx
├── SQL_Query_Explanations.docx
│
├── sql/
│   └── CRM_Training_Institute.sql
│
├── diagrams/
│   └── CRM_ER_Diagram.png
│
├── screenshots/
│   ├── database-tables.png
│   ├── student-leads.png
│   ├── courses-counselors.png
│   └── report-output.png
│
└── reports/
    └── README_Report_Outputs.txt
```

## ⚙️ How to Run the Project

### Prerequisites

- MySQL Server 8.0 or later
- MySQL Workbench
- Project files downloaded or cloned to your computer

### Setup Instructions

1. Clone or download this repository.
2. Open MySQL Workbench and connect to your local MySQL server.
3. Open `sql/CRM_Training_Institute.sql`.
4. Execute the complete SQL script.
5. Refresh the **SCHEMAS** panel.
6. Expand `training_institute_crm`, then expand **Tables**.
7. Confirm that all nine tables have been created.
8. Run the sample `SELECT` statements and report queries to inspect the data and outputs.

### Useful Verification Queries

```sql
USE training_institute_crm;

SHOW TABLES;

SELECT * FROM student_leads;
SELECT * FROM counselors;
SELECT * FROM courses;
SELECT * FROM batches;
SELECT * FROM admissions;
SELECT * FROM student_enrollments;
SELECT * FROM fee_payments;
```

## ⚠️ Important Database Reset Warning

The SQL script starts with:

```sql
DROP DATABASE IF EXISTS training_institute_crm;
```

This command **deletes the existing `training_institute_crm` database and all its tables and data**, then recreates it. Back up any important data before executing the full script again.

## 📚 Project Documentation

- **`CRM_Training_Institute_Documentation.docx`** – project overview, requirements, modules, database design, relationships, and execution guidance.
- **`SQL_Query_Explanations.docx`** – explanations of SQL queries, joins, subqueries, and reports.
- **`reports/README_Report_Outputs.txt`** – guidance for running and capturing report outputs.

## 🔮 Possible Future Enhancements

- Build a web interface for counselors and administrators.
- Add role-based access for institute staff.
- Connect the database to a Python Flask or Django application.
- Add dashboards for admissions, revenue, and counselor performance.
- Add automated reminders for pending follow-ups and fee dues.

## 👨‍💻 Author

**Jithendar Ramagiri**


---

<div align="center">

**Built as a MySQL database project for learning and demonstrating relational database concepts.**

</div>
