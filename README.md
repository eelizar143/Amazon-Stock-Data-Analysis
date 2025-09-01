# Amazon Stock Data Analysis (SQL)

This project explores the **FAANG stock dataset** (Facebook, Apple, Amazon, Netflix, Google) using SQL.  
It contains queries that demonstrate table design, aggregation, filtering, and trend analysis.  
The full query results and explanations are documented in [`project-report.md`](./project-report.md).

##  Repository Contents
- `queries.sql` – Contains all 12 SQL queries
- `project-report.md` – Full query results and detailed explanations
- `README.md` – Project overview (this file)

---

## Table Design
The dataset was structured into a SQL table with the following schema:

| Column       | Type         | Constraints |
|--------------|-------------|-------|
| record_date  | DATE         | Primary Key |
| open_price   | NUMERIC(8,4) | NOT NULL |
| high         | NUMERIC(8,4) | NOT NULL |
| low          | NUMERIC(8,4) | NOT NULL |
| close_price  | NUMERIC(8,4) | NOT NULL |
| adj_close    | NUMERIC(8,4) | NOT NULL |
| volume       | NUMERIC(9,0) | NOT NULL |

---

## Analysis Overview
The project includes **12 queries**, covering tasks such as:
1. Sorting and filtering by stock metrics  
2. Creating and updating new columns  
3. Extracting unique values  
4. Grouping by year and calculating average closing prices  
5. Filtering grouped results  
6. Measuring high–low differences over time  
7. Calculating percent changes between open and close  

---


## 🚀 How to Run
1. Open `queries.sql` in your SQL environment (PostgreSQL or compatible).  
2. Run queries individually to reproduce results.  
3. See [`report.md`](./report.md) for outputs and interpretation.  

---