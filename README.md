# Retail Sales Analysis SQL Project

## Project Overview

**Project Title**: Retail Sales Analysis   
**Database**: `p1_retail_db`

This project is designed to demonstrate SQL skills and techniques typically used by data analysts to explore, clean, and analyze retail sales data. The project involves setting up a retail sales database, performing exploratory data analysis (EDA), and answering specific business questions through SQL queries. This project is ideal for those who are starting their journey in data analysis and want to build a solid foundation in SQL.

## Objectives

1. **Set up a retail sales database**: Create and populate a retail sales database with the provided sales data.
2. **Data Cleaning**: Identify and remove any records with missing or null values.
3. **Exploratory Data Analysis (EDA)**: Perform basic exploratory data analysis to understand the dataset.
4. **Business Analysis**: Use SQL to answer specific business questions and derive insights from the sales data.

## Project Structure

### 1. Database Setup

- **Database Creation**: The project starts by creating a database named `p1_retail_db`.
- **Table Creation**: A table named `retail_sales` is created to store the sales data. The table structure includes columns for transaction ID, sale date, sale time, customer ID, gender, age, product category, quantity sold, price per unit, cost of goods sold (COGS), and total sale amount.

```sql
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
```

### 2. Data Exploration & Cleaning

- **Record Count**: Determine the total number of records in the dataset.
- **Customer Count**: Find out how many unique customers are in the dataset.
- **Category Count**: Identify all unique product categories in the dataset.
- **Null Value Check**: Check for any null values in the dataset and delete records with missing data.

```sql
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
```

### 3. Data Analysis & Findings

The following SQL queries were developed to answer specific business questions:

**Q1 How many customers we have?**
```sql
    SELECT 
        COUNT(DISTINCT customer_id) AS total_cutsomer
    FROM
        retail_sales;
```
**Q2 How many categories do we have?**
```sql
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
```
**Q3 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022**

```sql
    SELECT 
        *
    FROM
        retail_sales
    WHERE
        category = 'Clothing' AND quantiy >= 4
            AND sale_date BETWEEN '2022-11-01' AND '2022-11-30';
```
**Q4 Write a SQL query to calculate the total sales (total_sale) for each category.**
```sql
    SELECT 
        category, SUM(total_sale) AS total_sales, COUNT(*)
    FROM
        retail_sales
    GROUP BY category;
```
**Q5 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.**
```sql
    SELECT 
        AVG(age)
    FROM
        retail_sales
    WHERE
        category = 'Beauty';
```
**Q6 Write a SQL query to find all transactions where the total_sale is greater than 1000.**
```sql
    SELECT 
        *
    FROM
        retail_sales
    WHERE
        total_sale > 1000;
```
**Q7 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.**
```sql
    SELECT 
        category, gender, COUNT(*)
    FROM
        retail_sales
    GROUP BY gender , category
    ORDER BY 3;
```
**Q8 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year**
```sql
    SELECT 
        YEAR(sale_date), MONTH(sale_date), AVG(total_sale)
    FROM
        retail_sales
    GROUP BY 1 , 2
    ORDER BY 1 , 3 DESC;
```
**Q9 Write a SQL query to find the top 5 customers based on the highest total sales**
```sql
    SELECT 
        customer_id, SUM(total_sale) AS total_sales
    FROM
        retail_sales
    GROUP BY customer_id
    ORDER BY total_sales DESC
    LIMIT 5;
```
**Q10 Write a SQL query to find the number of unique customers who purchased items from each category.**
```sql
    SELECT 
        category, COUNT(DISTINCT customer_id)
    FROM
        retail_sales
    GROUP BY category;
```
**Q11 Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)**
```sql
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
```

## Findings

- **Customer Demographics**: The dataset includes customers from various age groups, with sales distributed across different categories such as Clothing and Beauty.
- **High-Value Transactions**: Several transactions had a total sale amount greater than 1000, indicating premium purchases.
- **Sales Trends**: Monthly analysis shows variations in sales, helping identify peak seasons.
- **Customer Insights**: The analysis identifies the top-spending customers and the most popular product categories.

## Reports

- **Sales Summary**: A detailed report summarizing total sales, customer demographics, and category performance.
- **Trend Analysis**: Insights into sales trends across different months and shifts.
- **Customer Insights**: Reports on top customers and unique customer counts per category.

## Conclusion

This project serves as a comprehensive introduction to SQL for data analysts, covering database setup, data cleaning, exploratory data analysis, and business-driven SQL queries. The findings from this project can help drive business decisions by understanding sales patterns, customer behavior, and product performance.

## How to Use

1. **Clone the Repository**: Clone this project repository from GitHub.
2. **Set Up the Database**: Run the SQL scripts provided in the `database_setup.sql` file to create and populate the database.
3. **Run the Queries**: Use the SQL queries provided in the `analysis_queries.sql` file to perform your analysis.
4. **Explore and Modify**: Feel free to modify the queries to explore different aspects of the dataset or answer additional business questions.



This project is part of my portfolio, showcasing the SQL skills essential for data analyst roles. If you have any questions, feedback, or would like to collaborate, feel free to get in touch!


Thank you for your support, and I look forward to connecting with you!
