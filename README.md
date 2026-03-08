# Amazon Sales Data Analysis using SQL

## Project Overview

This project analyzes Amazon sales transaction data using SQL to extract meaningful business insights. The analysis focuses on sales performance, customer behavior, product trends, and branch-level performance.

The project demonstrates practical SQL skills including data querying, aggregation, feature engineering, and advanced analytical queries such as window functions.

---

## Database Setup

A database named **amazon_sales** is created and a table called **sales_data** is defined to store the transactional sales information.

### Table: `sales_data`

The dataset contains information such as:

* Invoice ID
* Branch
* City
* Customer Type
* Gender
* Product Line
* Unit Price
* Quantity
* Tax/VAT
* Total Sales
* Date
* Time
* Payment Method
* Cost of Goods Sold (COGS)
* Gross Income
* Rating

---

## Feature Engineering

Additional columns were created to support better analysis:

### Time of Day

Transactions were categorized into:

* Morning
* Afternoon
* Evening

Using a **CASE statement**.

### Day Name

The weekday of each transaction was extracted using:

`DAYNAME()`

### Month Name

The month of each transaction was extracted using:

`MONTHNAME()`

These additional fields help analyze sales patterns across different time periods.

---

## Business Analysis Performed

The SQL queries answer several business questions such as:

### Sales Performance

* Which product line sells the most units
* Which product line generates the highest revenue
* Which city produces the highest sales
* Which month generates the most revenue

### Customer Insights

* Which customer type contributes the most revenue
* Gender-based purchasing behavior
* Customer distribution across branches

### Product Insights

* Average ratings for each product line
* Product lines performing above average sales
* Product popularity across cities

### Branch Performance

* Branch revenue comparison
* Sales patterns by branch
* Rating distribution across branches

### Time-Based Analysis

* Sales distribution by time of day
* Sales patterns by weekday
* Rating trends during different times of the day

---

## Window Function Analysis

Advanced SQL window functions were used to perform deeper analytical queries.

Examples include:

* Ranking product lines based on revenue
* Ranking cities by total sales
* Generating running totals of revenue over time
* Comparing product ratings within product categories

Window functions used:

* `ROW_NUMBER()`
* `RANK()`
* `DENSE_RANK()`
* `OVER()`
* `PARTITION BY`

These functions help perform **advanced analytical operations without collapsing rows using GROUP BY**.

---

## SQL Concepts Used

This project demonstrates the following SQL concepts:

### Data Definition

* `CREATE DATABASE`
* `CREATE TABLE`
* `ALTER TABLE`

### Data Querying

* `SELECT`
* `WHERE`
* `DISTINCT`

### Aggregations

* `COUNT()`
* `SUM()`
* `AVG()`
* `ROUND()`

### Grouping and Sorting

* `GROUP BY`
* `ORDER BY`
* `LIMIT`

### Conditional Logic

* `CASE`

### Filtering Groups

* `HAVING`

### Subqueries

### Date Functions

* `DAYNAME()`
* `MONTHNAME()`

### Window Functions

* `ROW_NUMBER()`
* `RANK()`
* `DENSE_RANK()`
* `OVER()`
* `PARTITION BY`

---

## Project Structure

```
amazon-sales-sql-analysis
│
├── amazon_sales_analysis.sql
└── README.md
```

---

## Skills Demonstrated

* SQL Data Analysis
* Feature Engineering using SQL
* Business Insight Extraction
* Data Aggregation and Filtering
* Analytical Query Writing
* Window Functions for Advanced Analysis

---

## Tools Used

* MySQL
* SQL
* Relational Database Concepts
