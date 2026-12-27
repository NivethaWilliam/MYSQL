
#Analyzing E -Learning Platform Purchases using MySQLREADME.md – SQL Joins & Data Analysis

A practical SQL project demonstrating different types of JOIN operations in MySQL to retrieve and analyze data from a Learner Management and Course Purchase database.

---

## 📌 Features & Operations Covered

1. **Database Table Relationships**:
   - `learners`: Stores learner details such as learner ID, full name, and country.
   - `courses`: Stores course details including course ID, course name, category, and unit price.
   - `purchases`: Stores purchase information such as learner ID, course ID, quantity, and purchase date.

2. **INNER JOIN**:
   - Combines data from `learners`, `purchases`, and `courses`.
   - Retrieves learners who have matching purchase records.
   - Displays learner details along with course and purchase information.

3. **LEFT JOIN**:
   - Retrieves all learners, including those without purchases.
   - Displays matching purchase and course details where available.
   - Helps identify learners who have not made any purchases.

4. **RIGHT JOIN**:
   - Retrieves course information along with matching purchase records.
   - Displays course details, learner information, and purchase amounts.
   - Helps analyze courses and their associated purchases.

5. **Calculated Columns**:
   - Calculates total purchase amount using `quantity * unit_price`.
   - Uses the `FORMAT()` function to display amounts with two decimal places.

6. **Data Sorting (`ORDER BY`)**:
   - Sorts records by purchase date.
   - Organizes learner records by learner ID and name.
   - Arranges course records by course ID and purchase date.

---

## 🗄️ Database Schema

### `learners` Table

| Column Name | Description |
| :--- | :--- |
| `learner_id` | Unique identifier for each learner |
| `full_name` | Full name of the learner |
| `country` | Country of the learner |

### `courses` Table

| Column Name | Description |
| :--- | :--- |
| `course_id` | Unique identifier for each course |
| `course_name` | Name of the course |
| `category` | Course category |
| `unit_price` | Price per course unit |

### `purchases` Table

| Column Name | Description |
| :--- | :--- |
| `learner_id` | Learner associated with the purchase |
| `course_id` | Course associated with the purchase |
| `quantity` | Number of units purchased |
| `purchase_date` | Date of purchase |

---

## 🔗 SQL JOIN Operations

### 1. INNER JOIN

- Combines records from all three tables.
- Returns only matching records between learners, purchases, and courses.
- Calculates the total purchase amount.

### 2. LEFT JOIN

- Returns all learners regardless of whether they have made purchases.
- Displays purchase and course details when matching records exist.
- Useful for identifying learners without purchases.

### 3. RIGHT JOIN

- Retrieves course records along with corresponding purchase information.
- Includes course records even when matching purchase information is unavailable.

---

## 🧮 Calculated Column

The project calculates the total purchase amount using the following expression:

```sql
FORMAT(p.quantity * c.unit_price, 2) AS total_amount
```

**Formula:**

Total Amount = Quantity × Unit Price

The `FORMAT()` function displays the calculated amount with two decimal places.

---

## 🚀 How to Run the Script

### Prerequisites

- MySQL Server installed and running.
- MySQL Workbench or MySQL Command Line Client.
- Existing database tables:
  - `learners`
  - `courses`
  - `purchases`

### Execution Steps

1. Open MySQL Workbench.
2. Connect to your MySQL database server.
3. Open the `MySQL Project 2 Final.sql` file.
4. Ensure the database containing the required tables is selected.
5. Execute the SQL queries using the Execute button (⚡).
6. Review the output of each JOIN operation.

### Via MySQL Command Line

```bash
mysql -u <username> -p < "MySQL Project 2 Final.sql"
```

---

## 📊 Key Analysis Performed

- Learner-wise course purchase analysis.
- Course category and purchase details.
- Purchase quantity and total purchase amount.
- Identification of learners with and without purchases.
- Course-wise purchase information.
- Combined analysis of learner, course, and purchase records.

---

## 🛠️ Tools & Technologies

- **Database:** MySQL
- **Query Language:** SQL
- **IDE:** MySQL Workbench
- **SQL Concepts:**
  - INNER JOIN
  - LEFT JOIN
  - RIGHT JOIN
  - SELECT
  - FORMAT()
  - ORDER BY
  - Table Relationships

---

## 📁 Project Structure

```text
MySQL-Project-2/
│
├── MySQL Project 2 Final.sql
└── README.md
```

---

## 🎯 Learning Outcomes

- Understanding relational database concepts.
- Implementing different types of SQL JOIN operations.
- Retrieving data from multiple related tables.
- Identifying matching and non-matching records.
- Performing calculations within SQL queries.
- Sorting and presenting meaningful query results.

---

## 📌 Conclusion

This project provides hands-on experience with SQL JOIN operations and relational database analysis using MySQL. It demonstrates how multiple tables can be connected to retrieve meaningful information about learners, courses, and purchases.


