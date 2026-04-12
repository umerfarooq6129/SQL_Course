# 📘 SQL Course

A comprehensive, hands-on SQL course covering everything from database creation to advanced window functions and joins. Each lesson is a standalone `.sql` file designed to be followed in order.

---

## 📂 Course Outline

| # | File | Description |
|---|------|-------------|
| 01 | `Create_New_Database_&_Table.sql` | Creating databases and defining table schemas |
| 02 | `Insert_Employee_Data.sql` | Inserting records into tables using `INSERT INTO` |
| 03 | `Create_New_Table_insert_&_delete_employee_data.sql` | Creating tables, inserting and deleting employee records |
| 04 | `Delete_table.sql` | Dropping and deleting tables |
| 05 | `Delete_Database.sql` | Deleting entire databases safely |
| 06 | `Update_Data_of_employees.sql` | Updating existing records with `UPDATE` |
| 07 | `Update_specific_data_or_in_bulk.sql` | Targeted and bulk data updates |
| 08 | `Practice_Previous_topics.sql` | Practice exercises covering lessons 01–07 |
| 09 | `Import_CSV_file_into_SQL_By_Code.sql` | Importing external CSV files into SQL tables |
| 10 | `Different_Operators_in_SQL.sql` | Arithmetic, comparison, and logical operators |
| 11 | `Between,_Like_And_In_Operators.sql` | Filtering data with `BETWEEN`, `LIKE`, and `IN` |
| 12 | `Null,_Order_by_And_Distinct_operators.sql` | Handling NULLs, sorting with `ORDER BY`, and `DISTINCT` |
| 13 | `Set_operators_in_SQL.sql` | `UNION`, `INTERSECT`, and `EXCEPT` set operations |
| 14 | `Functions_Aggregation_functions.sql` | Aggregate functions: `SUM`, `AVG`, `COUNT`, `MIN`, `MAX` |
| 15 | `String_Functions.sql` | String manipulation: `UPPER`, `LOWER`, `TRIM`, `CONCAT`, etc. |
| 16 | `Date_and_time_functions.sql` | Working with dates and times using built-in functions |
| 17 | `Conditional_Function.sql` | `CASE`, `IF`, `COALESCE`, `NULLIF` and conditional logic |
| 18 | `Windows_Functions.sql` | Window functions: `ROW_NUMBER`, `RANK`, `LEAD`, `LAG`, etc. |
| 19 | `Joins_in_SQL.sql` | `INNER`, `LEFT`, `RIGHT`, and `FULL OUTER` joins |

---

## 🚀 Getting Started

### Prerequisites

- A SQL environment such as **MySQL**, **PostgreSQL**, or **SQL Server**
- A SQL client such as:
  - [MySQL Workbench](https://www.mysql.com/products/workbench/)
  - [DBeaver](https://dbeaver.io/)
  - [pgAdmin](https://www.pgadmin.org/)
  - [VS Code](https://code.visualstudio.com/) with the SQL extension

### How to Use

1. Clone or download this repository.
2. Open your SQL client and connect to your database server.
3. Follow the files **in numerical order** (01 → 19).
4. Read the comments inside each `.sql` file — they explain every query step by step.

---

## 📚 Topics Covered

- **DDL** – `CREATE`, `DROP`, `ALTER`
- **DML** – `INSERT`, `UPDATE`, `DELETE`
- **DQL** – `SELECT`, filtering, sorting
- **Operators** – Comparison, logical, set, `LIKE`, `IN`, `BETWEEN`
- **Functions** – Aggregate, string, date/time, conditional
- **Window Functions** – Ranking, partitioning, frame specifications
- **Joins** – All major join types with practical examples

---

## 📝 Notes

- Files are designed to be run **sequentially** — later files may depend on tables or data created in earlier ones.
- Each file contains inline **SQL comments** (`-- like this`) explaining the logic.
- The course uses an **employee dataset** as its primary example throughout.

---

## 🤝 Contributing

Feel free to open issues or submit pull requests if you'd like to improve examples, fix typos, or add additional practice exercises.

---

*Happy querying! 🎯*
