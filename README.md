Service Company Data Analysis SQL Project
Project Overview
SQL analysis of service company data focusing on client relationships, departmental performance, and financial metrics.

--Database Setup & Data Cleaning

'''sql
CREATE DATABASE service;
USE service;
'''

-- Remove blank rows

'''sql
DELETE FROM serv 
WHERE client IS NULL OR revenue IS NULL;
'''

-- Strip $ and % symbols

'''sql
UPDATE serv 
SET 
    revenue = REPLACE(revenue, '$', ''),
    profit = REPLACE(profit, '$', ''),
    profitmargine = REPLACE(profitmargine, '%', '');
'''

Business Analysis Queries

--1. PayPal Clients

'''sql
SELECT client, payment
FROM serv
WHERE payment = 'paypal';
'''

--2. Clients per Department

'''sql
SELECT department, COUNT(client) AS Distinct_client
FROM serv
GROUP BY department;
'''

--3. Same Region as Amazon

'''sql
SELECT client
FROM serv
WHERE region = (SELECT region FROM serv WHERE client = 'amazon.com, inc.');
'''
--4. Revenue/Profit by Payment Method

'''sql
SELECT payment AS payment_method,
       SUM(CAST(revenue AS DECIMAL(10,2))) AS total_revenue,
       SUM(CAST(profit AS DECIMAL(10,2))) AS total_profit
FROM serv
GROUP BY payment;
'''

--5. High Margin Departments (>15%)

'''sql
SELECT department, AVG(profitmargine)
FROM serv
GROUP BY department
HAVING AVG(profitmargine) > 15
ORDER BY AVG(profitmargine) DESC;
'''
--6. Above-Average Revenue Clients

'''sql
SELECT Client, CAST(revenue AS DECIMAL(10,2)) AS revenue
FROM serv
WHERE revenue > (SELECT AVG(CAST(revenue AS DECIMAL(10,2))) FROM serv);
'''

--7. Top Region by Profit (Excluding <700)

'''sql
SELECT region, SUM(CAST(profit AS DECIMAL(10,2))) AS total_profit
FROM serv
WHERE CAST(profit AS DECIMAL(10,2)) > 700
GROUP BY region
ORDER BY total_profit DESC
LIMIT 1;
'''

--8. Strategy Department Clients

'''sql
SELECT client, revenue, region
FROM serv
WHERE department = 'strategy';
'''

--9. Maximum Revenue Client per Region

'''sql
SELECT region, client, revenue
FROM (
    SELECT *, ROW_NUMBER() OVER(PARTITION BY region ORDER BY CAST(revenue AS DECIMAL(10,2)) DESC) as rn
    FROM serv
) ranked
WHERE rn = 1;
'''

Key Insights :

Analysis of client payment preferences and departmental performance

Identification of high-performing regions and clients

Profitability analysis across different business segments

Regional champions and strategic client relationships

Technologies Used :

MySQL

Window Functions

Aggregate Functions

Subqueries

Data Cleaning Operations

This project demonstrates practical SQL skills for business data analysis using real-world service company data.

Author
Soumyaranjan