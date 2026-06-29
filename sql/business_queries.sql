-- =========================================
-- CUSTOMER CHURN ANALYSIS - SQL QUERIES
-- =========================================

-- Query 1: Total Number of Customers

SELECT COUNT(*) AS Total_Customers
FROM customer_churn_final;
-- Query 2: Total Churned Customers

SELECT COUNT(*) AS Churned_Customers
FROM customer_churn_final
WHERE Churn = 'Yes';

-- Query 3: Overall Churn Rate

SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM customer_churn_final;

-- Query 4: Churn Rate by Contract Type

SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM customer_churn_final
GROUP BY Contract
ORDER BY Churn_Rate_Percentage DESC;

-- =========================================
-- Query 5: Churn Rate by Internet Service
-- =========================================

SELECT
    InternetService,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100 / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn_final
GROUP BY InternetService
ORDER BY Churn_Rate DESC;

-- =========================================
-- Query 6: Churn Rate by Payment Method
-- =========================================

SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100 / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn_final
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

-- =========================================
-- Query 7: Average Monthly Charges
-- =========================================

SELECT
    Churn,
    ROUND(AVG(MonthlyCharges),2) AS Average_Monthly_Charges
FROM customer_churn_final
GROUP BY Churn;

-- =========================================
-- Query 8: Average Tenure
-- =========================================

SELECT
    Churn,
    ROUND(AVG(tenure),2) AS Average_Tenure
FROM customer_churn_final
GROUP BY Churn;

-- Query 9: Churn Rate by Senior Citizen

SELECT
    SeniorCitizen,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100 / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn_final
GROUP BY SeniorCitizen
ORDER BY Churn_Rate DESC;

-- Query 10: High-Risk Customer Segments

SELECT
    Contract,
    InternetService,
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100 / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn_final
GROUP BY Contract, InternetService, PaymentMethod
HAVING Total_Customers >= 20
ORDER BY Churn_Rate DESC
LIMIT 10;