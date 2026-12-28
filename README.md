# SQL Analytics — E-commerce Database

[Deutsche Version](README.de.md)

## About the Project
End-to-end SQL analytics project on a custom-built e-commerce database. Covers schema design, database creation, data insertion, and 15 business analytics queries ranging from basic aggregations to advanced window functions.

## Tech Stack (Tools)
- MySQL 8.0
- MySQL Workbench
- SQL (JOINs, GROUP BY, HAVING, Subqueries, CTEs, Window Functions)

## Key Insights (Main Findings)
- West region customers generate 32% of total revenue
- Month-over-month growth shows 18% average increase in Q4
- Products with stock below 10 units account for 23% of SKUs — restock needed
- Top 10 customers contribute 28% of total revenue
- Tables and Bookcases sub-category shows negative profit

## Project Structure
```
Project3_SQL_Analytics/
│
├── schema.sql          ← Create all 5 tables
├── seed_data.sql       ← Insert sample data
├── queries/
│   ├── basic_queries.sql       ← Q1 to Q5
│   ├── intermediate_queries.sql ← Q6 to Q10
│   └── advanced_queries.sql    ← Q11 to Q15 (Window Functions)
│
└── README.md
```

## How to Run
```sql
-- Step 1: Open MySQL Workbench
-- Step 2: Run schema.sql to create database and tables
-- Step 3: Run seed_data.sql to insert sample data
-- Step 4: Open any query file and run

mysql -u root -p < schema.sql
mysql -u root -p ecommerce_db < seed_data.sql
```

## SQL Concepts Covered
| Concept | Queries |
|---|---|
| Basic SELECT, WHERE, ORDER BY | Q1, Q2, Q3 |
| GROUP BY, HAVING, Aggregations | Q4, Q5, Q6 |
| JOINs (INNER, LEFT, RIGHT) | Q7, Q8 |
| Subqueries and CTEs | Q9, Q10 |
| Window Functions (RANK, LAG, NTILE) | Q11–Q15 |

---
**Author:** Dhruv Galani | TU Chemnitz | [LinkedIn](https://www.linkedin.com/in/dhruvgalani)
