USE customer_churn;

-- Total Customers
SELECT COUNT(*) AS Total_Customers
FROM customer_churn_final;

-- Total Churned Customers
SELECT COUNT(*) AS Churned_Customers
FROM customer_churn_final
WHERE Churn = 'Yes';

-- Churn Rate
SELECT
ROUND(
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)
*100.0/COUNT(*),2
) AS Churn_Rate
FROM customer_churn_final;

-- Customers by Contract
SELECT Contract,
COUNT(*) AS Customers
FROM customer_churn_final
GROUP BY Contract
ORDER BY Customers DESC;

-- Churn by Internet Service
SELECT InternetService,
COUNT(*) AS Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned
FROM customer_churn_final
GROUP BY InternetService;

-- Average Monthly Charges
SELECT ROUND(AVG(MonthlyCharges),2)
AS Avg_Monthly_Charges
FROM customer_churn_final;

-- Average Tenure
SELECT ROUND(AVG(tenure),2)
AS Avg_Tenure
FROM customer_churn_final;

-- Payment Method Analysis
SELECT PaymentMethod,
COUNT(*) AS Customers
FROM customer_churn_final
GROUP BY PaymentMethod
ORDER BY Customers DESC;