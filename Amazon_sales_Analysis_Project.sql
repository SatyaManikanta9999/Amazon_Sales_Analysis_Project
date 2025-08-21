-- 1. Build Database and Create Table

CREATE DATABASE amazon_sales;

USE amazon_sales;

CREATE TABLE sales_data (
    invoice_id VARCHAR(30) NOT NULL,
    branch VARCHAR(5) NOT NULL,
    city VARCHAR(30) NOT NULL,
    customer_type VARCHAR(30) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    product_line VARCHAR(100) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL,
    vat DECIMAL(6, 4) NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    date DATE NOT NULL,
    time TIME NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    cogs DECIMAL(10, 2) NOT NULL,
    gross_margin_percentage DECIMAL(11, 9) NOT NULL,
    gross_income DECIMAL(10, 2) NOT NULL,
    rating FLOAT NOT NULL
);

-- 2. Feature Engineering

ALTER TABLE sales_data ADD COLUMN time_of_day VARCHAR(10);

UPDATE sales_data
SET time_of_day = CASE
    WHEN TIME(time) BETWEEN '00:00:00' AND '11:59:59' THEN 'Morning'
    WHEN TIME(time) BETWEEN '12:00:00' AND '17:59:59' THEN 'Afternoon'
    ELSE 'Evening'
END;

-- 2.2 Add day_name
ALTER TABLE sales_data ADD COLUMN day_name VARCHAR(10);

UPDATE sales_data
SET day_name = DAYNAME(date);

-- 2.3 Add month_name
ALTER TABLE sales_data ADD COLUMN month_name VARCHAR(10);


UPDATE sales_data
SET month_name = MONTHNAME(date);

-- 3. Exploratory Data Analysis (Answering Business Questions)


-- 1. Count of distinct cities
SELECT COUNT(DISTINCT city) AS distinct_cities FROM sales_data;

-- 2. Each branch's corresponding city
SELECT DISTINCT branch, city FROM sales_data;

-- 3. Count of distinct product lines
SELECT COUNT(DISTINCT product_line) AS distinct_product_lines FROM sales_data;

-- 4. Most frequent payment method
SELECT payment_method, COUNT(*) AS frequency
FROM sales_data
GROUP BY payment_method
ORDER BY frequency DESC
LIMIT 1;

-- B. Sales & Revenue Insights

-- 5. Product line with highest sales (quantity)
SELECT product_line, SUM(quantity) AS total_sold
FROM sales_data
GROUP BY product_line
ORDER BY total_sold DESC
LIMIT 1;

-- 6. Revenue generated each month
SELECT month_name, ROUND(SUM(total), 2) AS total_revenue
FROM sales_data
GROUP BY month_name
ORDER BY STR_TO_DATE(CONCAT('2020-', month_name, '-01'), '%Y-%M-%d');

-- 7. Month with highest COGS
SELECT month_name, SUM(cogs) AS total_cogs
FROM sales_data
GROUP BY month_name
ORDER BY total_cogs DESC
LIMIT 1;

-- 8. Product line with highest revenue
SELECT product_line, SUM(total) AS revenue
FROM sales_data
GROUP BY product_line
ORDER BY revenue DESC
LIMIT 1;

-- 9. City with highest revenue
SELECT city, SUM(total) AS revenue
FROM sales_data
GROUP BY city
ORDER BY revenue DESC
LIMIT 1;

-- 10. Product line with highest VAT
SELECT product_line, SUM(vat) AS total_vat
FROM sales_data
GROUP BY product_line
ORDER BY total_vat DESC
LIMIT 1;

-- 11. Mark product lines as Good/Bad based on average sales
SELECT *,
       CASE
           WHEN quantity > (SELECT AVG(quantity) FROM sales_data) THEN 'Good'
           ELSE 'Bad'
       END AS sales_tag
FROM sales_data;

-- 12. Branch exceeding average product sales
SELECT branch, SUM(quantity) AS total_quantity
FROM sales_data
GROUP BY branch
HAVING total_quantity > (SELECT AVG(quantity) FROM sales_data);


-- C. Customer Analysis

-- 13. Most frequent product line per gender
SELECT gender, product_line, COUNT(*) AS freq
FROM sales_data
GROUP BY gender, product_line
ORDER BY gender, freq DESC;

-- 14. Average rating per product line
SELECT product_line, ROUND(AVG(rating), 2) AS avg_rating
FROM sales_data
GROUP BY product_line;

-- 15. Time of day sales per weekday
SELECT day_name, time_of_day, COUNT(*) AS sales_count
FROM sales_data
GROUP BY day_name, time_of_day
ORDER BY day_name;

-- 16. Customer type contributing highest revenue
SELECT customer_type, SUM(total) AS revenue
FROM sales_data
GROUP BY customer_type
ORDER BY revenue DESC
LIMIT 1;

-- 17. City with highest VAT percentage
SELECT city, AVG(vat) AS avg_vat
FROM sales_data
GROUP BY city
ORDER BY avg_vat DESC
LIMIT 1;

-- 18. Customer type with highest VAT
SELECT customer_type, SUM(vat) AS total_vat
FROM sales_data
GROUP BY customer_type
ORDER BY total_vat DESC
LIMIT 1;

-- 19. Count of distinct customer types
SELECT COUNT(DISTINCT customer_type) AS customer_types FROM sales_data;

-- 20. Count of distinct payment methods
SELECT COUNT(DISTINCT payment_method) AS payment_methods FROM sales_data;

-- 21. Most frequent customer type
SELECT customer_type, COUNT(*) AS freq
FROM sales_data
GROUP BY customer_type
ORDER BY freq DESC
LIMIT 1;

-- 22. Customer type with highest purchase frequency
SELECT customer_type, COUNT(*) AS total_purchases
FROM sales_data
GROUP BY customer_type
ORDER BY total_purchases DESC
LIMIT 1;

-- D. Gender & Rating Patterns

-- 23. Predominant gender
SELECT gender, COUNT(*) AS count
FROM sales_data
GROUP BY gender
ORDER BY count DESC
LIMIT 1;

-- 24. Gender distribution by branch
SELECT branch, gender, COUNT(*) AS count
FROM sales_data
GROUP BY branch, gender;

-- 25. Time of day with most ratings
SELECT time_of_day, AVG(rating) AS avg_rating
FROM sales_data
GROUP BY time_of_day
ORDER BY avg_rating DESC
LIMIT 1;

-- 26. Time of day with highest ratings per branch
SELECT branch, time_of_day, AVG(rating) AS avg_rating
FROM sales_data
GROUP BY branch, time_of_day
ORDER BY branch, avg_rating DESC;

-- 27. Day with highest average ratings
SELECT day_name, AVG(rating) AS avg_rating
FROM sales_data
GROUP BY day_name
ORDER BY avg_rating DESC
LIMIT 1;

-- 28. Day with highest avg ratings per branch
SELECT branch, day_name, AVG(rating) AS avg_rating
FROM sales_data
GROUP BY branch, day_name
ORDER BY branch, avg_rating DESC;



-- Key Insights from the Amazon Sales Data Project

/* 
1.Product Analysis Insights

The product line with the highest sales volume is “Food and beverages”.

The product line with the lowest performance is “Health and beauty”.

Product lines show varying performance by gender and customer type.



2. Sales Trend Insights:

Most sales occur in the Evening, followed by Afternoon.

Peak sales days are Friday and Saturday.

Monthly sales peaked in March.



3.Customer Analysis Insights

Member customers purchase more frequently and generate higher revenue.

The most common customer type is Member.

Gender analysis shows preference patterns — some product lines are more popular among specific genders.

The majority of purchases are made by Female customers overall.


4.City and Branch Insights

Yangon is the city with the highest revenue.

Naypyitaw has the lowest sales performance.


5.Customer Rating Insights

Ratings are highest in the Evening.

The weekend (especially Friday and Saturday) sees the best customer ratings.

Yangon branch shows relatively higher average ratings compared to others.

*/





