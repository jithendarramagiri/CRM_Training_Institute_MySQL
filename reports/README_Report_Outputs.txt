## 📊 Business Report Outputs

The CRM for Training Institute database provides five SQL-based business reports. These reports transform student, counselor, admission, enrollment, and payment records into useful information for institute management.

### 1. Daily Student Inquiry Report
- Displays the number of student inquiries received on each date.
- Helps identify daily inquiry trends and lead sources.
- Uses aggregate functions and `GROUP BY`.

### 2. Counselor Performance Report
- Displays the total leads assigned to each counselor.
- Tracks new and converted leads.
- Uses `LEFT JOIN`, `COUNT()`, and conditional aggregation with `CASE`.

### 3. Overall Admission Conversion Report
- Calculates the total number of student leads.
- Identifies successfully converted leads.
- Calculates the overall admission conversion percentage.
- Uses `SUM()`, `CASE`, and mathematical expressions.

### 4. Pending Fee Report
- Displays student enrollment fee details.
- Calculates the total successful payments received.
- Identifies the outstanding fee balance.
- Uses multiple `JOIN` operations, `SUM()`, and `HAVING`.

### 5. Course-wise Student Enrollment Report
- Displays the total number of students enrolled in each course.
- Identifies active enrollments.
- Helps compare course demand.
- Uses `LEFT JOIN`, `COUNT()`, `GROUP BY`, and conditional aggregation.

### ▶️ How to Execute Business Reports

1. Open `sql/CRM_Training_Institute.sql` in MySQL Workbench.
2. Locate the `BUSINESS REPORTS` section.
3. Select and execute each report query individually.
4. View the generated results in the MySQL Workbench Result Grid.

**Database:** `training_institute_crm`  
**Execution Tool:** MySQL Workbench  
**Report Type:** SQL-based Business Reports

**Note:** All report results are generated dynamically from the database records. The SQL script contains the actual report queries and is the source of truth for their calculations.