# Sales-Analysis-Database
SQL project analyzing sales, people, product, and geography data for a hypothetical chocolate company — covering joins, aggregations, filters, case logic, and subqueries.

# 🍫 Chocolate Company SQL Analysis

This SQL project explores sales and operational data from a fictional chocolate company. It demonstrates SQL skills across querying, filtering, joining, aggregation, and derived table creation using a multi-table relational schema.

---

## 📂 Dataset Overview

The database includes four tables:

| Table Name | Description |
|------------|-------------|
| `sales`    | Contains transaction data including sale date, amount, number of boxes, number of customers, GeoID (location), SPID (salesperson), and PID (product) |
| `people`   | Information on salespeople, their teams, and locations |
| `products` | Contains product categories and cost-related information |
| `geo`      | Regional and geographic data for different markets |

---

## 🧠 Key SQL Concepts Demonstrated

- ✅ Basic querying (`SELECT`, `WHERE`, `ORDER BY`, `LIMIT`)
- ✅ Filtering using `IN`, `BETWEEN`, `LIKE`, `IS NULL`, and `CASE`
- ✅ Sorting and conditional logic using `CASE` statements
- ✅ Aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `STDDEV`
- ✅ Grouping data with `GROUP BY`
- ✅ Multi-level joins: `INNER JOIN`, `LEFT JOIN`, `CROSS JOIN`
- ✅ Derived tables using `CREATE TABLE AS`
- ✅ Subsetting data based on business logic (KPIs like revenue, boxes sold, etc.)

---

## 📊 Example Use Cases from the Project

- **Sales performance** by product, region, and sales team
- **Churn detection** via customer volume and amount filters
- **Team-level reporting** with aggregation and ranking
- **Revenue breakdowns** by product category and geography
- **Data cleaning** and filtering using `IS NULL` or blank fields
- **Creating report-ready datasets** with calculated fields


## 📄 File Included

| File Name                          | Description                            |
|-----------------------------------|----------------------------------------|
| `chocolate_company_analysis.sql`  | Full SQL script with over 100 queries  |
|  |
| *(Optional)* `LICENSE`            | MIT License for open-source use        |


## 🛠️ Tools & Compatibility

- SQL syntax is compatible with:  
  ✅ MySQL / MariaDB  
  ✅ PostgreSQL  
  ✅ BigQuery (with slight edits)  
  ✅ SQLite (some changes may be required)



## 🚀 How to Use

1. Clone the repo or download the `.sql` file
2. Load the `.sql` script in your SQL editor
3. Run queries on your custom chocolate company database (schema structure provided)
4. Extend queries for Power BI dashboards or data science applications

## 📄 License

This project is open-source under the [MIT License](LICENSE).
Feel free to use, modify, or extend it with credit.

