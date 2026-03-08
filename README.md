# Amazon Sales Data Analysis using SQL

## Project Overview

This project analyzes Amazon sales transaction data using SQL.
The goal of the analysis is to extract meaningful business insights related to sales performance, customer behavior, product performance, and revenue trends.

The project demonstrates how SQL can be used for **data cleaning, feature engineering, and exploratory data analysis (EDA)**.

---

## Database Creation

A database named **`amazon_sales`** is created and a table called **`sales_data`** is defined to store transactional sales information.

### Table: `sales_data`

The table contains fields such as:

* Invoice ID
* Branch
* City
* Customer Type
* Gender
* Product Line
* Unit Price
* Quantity
* VAT
* Total Sales
* Date and Time
* Payment Method
* Cost of Goods Sold (COGS)
* Gross Margin Percentage
* Gross Income
* Rating

---

## Feature Engineering

Additional columns were created to enhance analysis:

### 1. Time of Day

Transactions were categorized into:

* Morning
* Afternoon
* Evening

Using a **CASE statement**.

### 2. Day Name

The weekday of each transaction was extracted using:

`DAYNAME()`

### 3. Month Name

The month of each transaction was extracted using:

`MONTHNAME()`

These features help analyze **sales trends across time periods**.

---

## Business Questions Answered

### Sales & Revenue Analysis

* Which product line sells the most units?
* Which product line generates the highest revenue?
* Which city generates the highest revenue?
* Which month produces the most revenue?
* Which product line generates the highest VAT?

### Customer Analysis

* Which customer type contributes the most revenue?
* Which customer type purchases most frequently?
* Which gender buys more products?
* Which product lines are popular among each gender?

### Product Insights

* Average rating per product line
* Product performance classification using CASE statements
* Product lines performing above average sales

### Branch Performance

* Branch sales comparison
* Branch revenue patterns
* Rating patterns across branches

### Time-Based Analysis

* Sales distribution by time of day
* Sales patterns across weekdays
* Best rating periods during the day
* Days with highest customer ratings

---

## SQL Concepts Used

This project demonstrates the following SQL skills:

* Data Definition Language (DDL)

  * `CREATE DATABASE`
  * `CREATE TABLE`
  * `ALTER TABLE`

* Data Querying

  * `SELECT`
  * `WHERE`

* Aggregations

  * `COUNT()`
  * `SUM()`
  * `AVG()`
  * `ROUND()`

* Grouping and Sorting

  * `GROUP BY`
  * `ORDER BY`
  * `LIMIT`

* Conditional Logic

  * `CASE`

* Filtering Groups

  * `HAVING`

* Subqueries

* Date Functions

  * `DAYNAME()`
  * `MONTHNAME()`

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

---

## Tools Used

* MySQL
* SQL
* Relational Database Concepts
