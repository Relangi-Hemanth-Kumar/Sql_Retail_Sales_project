create database salesproject;
show databases;
use salesproject;
-- creating table
CREATE TABLE retaretail_salesil_sales (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(10),
    age INT,
    category VARCHAR(20),
    quantiy INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);
SELECT 
    *
FROM
    retail_sales;
-- Dealing with null values
SELECT 
    *
FROM
    retail_sales
WHERE
    transactions_id IS NULL;
SELECT 
    *
FROM
    retail_sales
WHERE
    sale_date IS NULL;
SELECT 
    *
FROM
    retail_sales
WHERE
    sale_time IS NULL;
-- for all values at one
SELECT 
    *
FROM
    retail_sales
WHERE
    transactions_id IS NULL
        OR sale_date IS NULL
        OR sale_time IS NULL
        OR customer_id IS NULL
        OR gender IS NULL
        OR age IS NULL
        OR category IS NULL
        OR quantiy IS NULL
        OR price_per_unit IS NULL
        OR cogs IS NULL
        OR total_sale IS NULL;
-- if there are null values we try to remove it 
set sql_safe_updates=0;
DELETE FROM retail_sales 
WHERE
    transactions_id IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR customer_id IS NULL
    OR gender IS NULL
    OR age IS NULL
    OR category IS NULL
    OR quantiy IS NULL
    OR price_per_unit IS NULL
    OR cogs IS NULL
    OR total_sale IS NULL;
SELECT 
    COUNT(*) AS total_sales
FROM
    retail_sales;
-- Q1 How many customers we have?
SELECT 
    COUNT(DISTINCT customer_id) AS total_cutsomer
FROM
    retail_sales;
-- Q2 How many categories do we have
SELECT 
    COUNT(DISTINCT category) AS total_category
FROM
    retail_sales;
SELECT 
    *
FROM
    retail_sales
WHERE
    sale_date = '2022-11-05';
-- Q3 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:
SELECT 
    *
FROM
    retail_sales
WHERE
    category = 'Clothing' AND quantiy >= 4
        AND sale_date BETWEEN '2022-11-01' AND '2022-11-30';
-- Q4 Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT 
    category, SUM(total_sale) AS total_sales, COUNT(*)
FROM
    retail_sales
GROUP BY category;
-- Q5 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:
SELECT 
    AVG(age)
FROM
    retail_sales
WHERE
    category = 'Beauty';
-- Q6 Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT 
    *
FROM
    retail_sales
WHERE
    total_sale > 1000;
-- Q7 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
SELECT 
    category, gender, COUNT(*)
FROM
    retail_sales
GROUP BY gender , category
ORDER BY 3;
-- Q8 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:
SELECT 
    YEAR(sale_date), MONTH(sale_date), AVG(total_sale)
FROM
    retail_sales
GROUP BY 1 , 2
ORDER BY 1 , 3 DESC;
-- Q9 Write a SQL query to find the top 5 customers based on the highest total sales 
SELECT 
    customer_id, SUM(total_sale) AS total_sales
FROM
    retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;
-- Q10 Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT 
    category, COUNT(DISTINCT customer_id)
FROM
    retail_sales
GROUP BY category;
-- Q11 Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):
with  noon as
(
select *,
	case 
		when  Hour(sale_time) <12 then "Morning"
		when Hour(sale_time) between 12 and 17 then "Afternoon"
		else "Evening"
        end as shift
	from retail_sales
)
select shift,count(shift) from noon group by shift;