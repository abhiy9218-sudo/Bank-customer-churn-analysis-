CREATE TABLE bank_customer_churn(
    RowNumber INT,
    CustomerId BIGINT,
    Surname VARCHAR(100),
    CreditScore INT,
    Geography VARCHAR(50),
    Gender VARCHAR(20),
    Age INT,
    Tenure INT,
    Balance NUMERIC(15,2),
    NumOfProducts INT,
    HasCrCard INT,
    IsActiveMember INT,
    EstimatedSalary NUMERIC(15,2),
    Exited INT
);
select * from bank_customer_churn;

COPY bank_customer_churn
FROM 'C:\sonali\bank_Churn_Modelling.csv'
DELIMITER ','
CSV HEADER;

--1 Total Customers = 10000

SELECT COUNT(*) AS total_customers
FROM bank_customer_churn;

-- 2 Churned Customers = 2037
SELECT COUNT(*)
FROM bank_customer_churn
WHERE exited=1;

-- 3 Churn Rate = 20.37
SELECT
ROUND(
100.0 * SUM(exited)/COUNT(*),
2
) AS churn_rate
FROM bank_customer_churn;

-- 4 Churn by Gender 
SELECT
gender,
COUNT(*) customers,
SUM(exited) churned,
ROUND(100.0*SUM(exited)/COUNT(*),2) churn_rate
FROM bank_customer_churn
GROUP BY gender;

-- 5 Churn by Geography 
SELECT
geography,
COUNT(*) customers,
SUM(exited) churned,
ROUND(100.0*SUM(exited)/COUNT(*),2) churn_rate
FROM bank_customer_churn
GROUP BY geography
ORDER BY churn_rate DESC;

-- 6 Age Group Analysis 
SELECT
CASE
WHEN age < 30 THEN 'Under 30'
WHEN age BETWEEN 30 AND 50 THEN '30-50'
ELSE 'Above 50'
END age_group,
COUNT(*) customers,
SUM(exited) churned
FROM bank_customer_churn
GROUP BY age_group;

-- 7 Average Balance by Churn
SELECT
exited,
AVG(balance)
FROM bank_customer_churn
GROUP BY exited;

-- 8 Credit Score Analysis
SELECT
CASE
WHEN creditscore < 500 THEN 'Poor'
WHEN creditscore < 700 THEN 'Average'
ELSE 'Good'
END credit_category,
COUNT(*),
SUM(exited)
FROM bank_customer_churn
GROUP BY credit_category;

-- Active Members vs Churn
SELECT
isactivemember,
COUNT(*) customers,
SUM(exited) churned
FROM bank_customer_churn
GROUP BY isactivemember;

-- 10 Products vs Churn
SELECT
numofproducts,
COUNT(*) customers,
SUM(exited) churned
FROM bank_customer_churn
GROUP BY numofproducts
ORDER BY numofproducts;



