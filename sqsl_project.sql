CREATE DATABASE service;
USE service;
-- 1. DATA CLEANING :
-- remove blank rows :

DELETE FROM serv 
WHERE
    client IS NULL OR revenue IS NULL;

-- strip $ and %.

UPDATE serv 
SET 
    revenue = REPLACE(revenue, '$', ''),
    profit = REPLACE(profit, '$', ''),
    profitmargine = REPLACE(profitmargine, '%', '');
    
-- BUSINESS QUESTIONS :
-- 1. List all clients who made payments using PayPal.

SELECT 
    client, payment
FROM
    serv
WHERE
    payment = 'paypal';
    
-- 2. Find the number of distinct clients in each department.

SELECT
    department, COUNT(client) AS Distinct_client
FROM
    serv
GROUP BY department;

-- 3. Show all clients who are from the same region as 'Amazon.com, Inc.' :

SELECT 
    client
FROM
    serv
WHERE
    region = (SELECT 
            region
        FROM
            serv
        WHERE
            client = 'amazon.com, inc. ');
            
-- 4. Find the total revenue and total profit for each payment method.

SELECT DISTINCT
    payment AS payment_method,
    SUM(CAST(revenue AS DECIMAL (10 , 2 ))) AS total_revenue,
    SUM(CAST(profit AS DECIMAL (10 , 2 ))) AS total_profit
FROM
    serv
GROUP BY payment;

-- 5. List all departments where the average profit margin is greater than 15% :

SELECT 
    department, AVG(profitmargine)
FROM
    serv
GROUP BY department
HAVING AVG(profitmargine) > 15
ORDER BY AVG(profitmargine) DESC;

-- 6. Show clients whose revenue is above the overall average revenue.

select avg(cast(revenue as decimal(10, 2))) as avg_rev from serv;

SELECT 
    Client, CAST(revenue AS DECIMAL (10 , 2 )) AS revenue
FROM
    serv
WHERE
    revenue > (SELECT 
            AVG(CAST(revenue AS DECIMAL (10 , 2 )))
        FROM
            serv);

-- 7. Find the top region by profit, but exclude transactions with profit less than 700.

SELECT 
    region,
    SUM(CAST(profit AS DECIMAL (10 , 2 ))) AS total_profit
FROM
    serv
WHERE
    CAST(profit AS DECIMAL (10 , 2 )) > 700
GROUP BY region
ORDER BY total_profit DESC
LIMIT 1;

-- 8. Display the client, revenue, and region for all clients in the Strategy department.
SELECT 
    client, revenue, region
FROM
    serv
WHERE
    department = 'strategy';
    
-- 9. For each region, find the client with the maximum revenue.

SELECT region, client, revenue
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY region ORDER BY CAST(revenue AS DECIMAL(10,2)) DESC) as rn
    FROM serv
) ranked
WHERE rn = 1;









