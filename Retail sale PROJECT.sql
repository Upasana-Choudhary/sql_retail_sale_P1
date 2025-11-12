use retailsale_db;
DROP TABLE IF EXISTS retailsale ;
create table retailsale 
(
transactions_id INT PRIMARY KEY,
sale_date DATE,
sale_time TIME,
customer_id INT,
gender VARCHAR(15),
age INT,
category  VARCHAR(15),
quantiy INT,
price_per_unit FLOAT,
cogs FLOAT,
total_sale FLOAT
);

SELECT * FROM retailsale;
describe retailsale;
SELECT COUNT(*) FROM retailsale;
use retailsale_db;

-- CHECKING NULLS

SELECT * FROM retailsale
where 
transactions_id IS NULL
OR 
sale_date IS NULL
OR
sale_time IS NULL
OR
customer_id IS NULL 
OR
age IS NULL 
OR 
quantiy IS NULL
OR
total_sale IS NULL
OR
price_per_unit IS NULL;

-- DATA EXPLORATION

-- HOW MANY SALES WE HAVE?
SELECT COUNT(*) as total_sale FROM retailsale;

-- how many UNIQUE customer we have?
SELECT COUNT(distinct customer_id) as total_sale FROM retailsale;

-- how many categories we have?

SELECT COUNT(distinct category) as total_sale FROM retailsale;

SELECT distinct category FROM retailsale;

-- BUSSINESS PROBLEMS->

-- 1. Write a SQL query to retrieve all the columns for sale made on '2022-11-05'

SELECT * FROM retailsale
WHERE sale_date = '2022-11-05';

-- 2. Write a SQL query to retrieve all the transactions where category is 'clothing' and quantity sold is more than 10 
-- in the month of nov-2022. 

SELECT * FROM retailsale
WHERE 
     category = 'clothing'
     and
     quantiy >= 4
     and 
	 DATE_FORMAT(sale_date, '%Y-%m') = '2022-11';
     
-- 3. Write a SQL query to calculate the total sale for each category. 
     SELECT 
           category,
           SUM(total_sale) as net_sale,
           COUNT(*) AS total_orders
	 FROM retailsale
     GROUP BY category;

-- 4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category. 
SELECT
      ROUND(avg(AGE),2) as avg_age, 
      category
FROM retailsale
WHERE category = 'Beauty';

-- 5. Write a SQL query to find all transactions where total sale is greater than 1000.
SELECT * 
FROM retailsale 
WHERE total_sale > 1000;

-- Write a SQL query to find the total number of transactions (transaction id) made by each gender in each category. 
SELECT 
COUNT(transactions_id) AS total_transactions,
     gender,
     category
FROM retailsale 
GROUP BY gender , category
ORDER BY category;

-- 6. Write a SQL query to calculate the average sale for each month. Find out best selling month in each year. 
SELECT * FROM retailsale;

SELECT 
      year,
      Month,
      avg_sale
FROM 
(
SELECT
	 YEAR(sale_date) AS Year,
     MONTH(sale_date) AS Month,
     ROUND(AVG(total_sale),2) AS avg_sale,
     RANK() OVER (PARTITION BY YEAR(sale_date) ORDER BY ROUND(AVG(total_sale),2)) AS Ranks
FROM retailsale 
GROUP BY Month,year 
) as t1
WHERE Ranks = 1;

use retailsale_db;
SELECT * FROM RETAILSALE;

-- Write down a SQL query to find the top 5 customers based on the total highest sale. 
SELECT
customer_id AS CUSTOMER,
SUM(total_sale) as totalsale
FROM retailsale
GROUP BY customer_id
ORDER BY  totalsale DESC
LIMIT 5;

-- 9. Write a SQL query to find the number of unique customers who purchased items for each category. 
SELECT
    category,
    COUNT(distinct customer_id) 
FROM retailsale
GROUP BY category;

-- 10. Write a SQL query to create each shift and number of orders 
-- (eg. morning < = 12 , afternoon between 12 & 17 and evening > 17)

SELECT * FROM retailsale;

WITH hourly_sale
AS(
SELECT *,
     CASE
         WHEN hour(sale_time) < 12 THEN 'Morning'
         WHEN hour(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
         ELSE 'Evening'
     END AS shift
FROM retailsale
)
 SELECT
      shift,
      COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift
;

-- END OF PROJECT.




     


     

     

     
     

















