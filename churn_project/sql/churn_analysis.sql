-- =========================================
-- PROJECT: TELCO CUSTOMER CHURN ANALYSIS
-- DATABASE: telco_churn
-- TABLE: customers
-- TOOL: MySQL
-- =========================================

-- 1. Select database
USE telco_churn;


-- 2. Check total customers
SELECT
    COUNT(*) AS total_customers
FROM customers;


-- 3. Check table structure
DESCRIBE customers;


-- 4. Preview customer records
SELECT *
FROM customers
LIMIT 10;

-- =========================================
-- 2. OVERALL CHURN ANALYSIS
-- =========================================

-- 2.1 Customer distribution by churn status

SELECT
    Churn,
    COUNT(*) AS customer_count
FROM customers
GROUP BY Churn;


-- 2.2 Overall churn rate

SELECT
    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers;

-- =========================================
-- 3. CHURN BY CONTRACT TYPE
-- =========================================

SELECT
    Contract,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers

GROUP BY Contract

ORDER BY churn_rate_percentage DESC;

-- =========================================
-- 4. CHURN BY PAYMENT METHOD
-- =========================================

SELECT
    PaymentMethod,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers

GROUP BY PaymentMethod

ORDER BY churn_rate_percentage DESC;

-- =========================================
-- 5. CHURN BY CUSTOMER TENURE
-- =========================================

SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 Months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months'
        WHEN tenure BETWEEN 25 AND 36 THEN '25-36 Months'
        WHEN tenure BETWEEN 37 AND 48 THEN '37-48 Months'
        ELSE '49-72 Months'
    END AS tenure_group,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers

GROUP BY tenure_group

ORDER BY MIN(tenure);

-- =========================================
-- 6. CHURN BY INTERNET SERVICE
-- =========================================

SELECT
    InternetService,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers

GROUP BY InternetService

ORDER BY churn_rate_percentage DESC;

-- =========================================
-- 7. CHURN BY PAPERLESS BILLING
-- =========================================

SELECT
    PaperlessBilling,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers

GROUP BY PaperlessBilling

ORDER BY churn_rate_percentage DESC;

-- =========================================
-- 8. CHURN BY MONTHLY CHARGES
-- =========================================

SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low Charges'
        WHEN MonthlyCharges <= 70 THEN 'Medium Charges'
        ELSE 'High Charges'
    END AS charge_group,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers

GROUP BY charge_group

ORDER BY
    CASE charge_group
        WHEN 'Low Charges' THEN 1
        WHEN 'Medium Charges' THEN 2
        ELSE 3
    END;


-- =========================================
-- 9. AVERAGE MONTHLY CHARGES BY CHURN
-- =========================================

SELECT
    Churn,

    COUNT(*) AS customer_count,

    ROUND(
        AVG(MonthlyCharges),
        2
    ) AS average_monthly_charges

FROM customers

GROUP BY Churn;

-- =========================================
-- 10. REVENUE IMPACT OF CHURN
-- =========================================

SELECT
    COUNT(*) AS churned_customers,

    ROUND(
        SUM(MonthlyCharges),
        2
    ) AS monthly_revenue_lost,

    ROUND(
        SUM(MonthlyCharges) * 12,
        2
    ) AS annualized_revenue_lost

FROM customers

WHERE Churn = 'Yes';

-- =========================================
-- 11. CHURN BY SENIOR CITIZEN STATUS
-- =========================================

SELECT
    CASE
        WHEN SeniorCitizen = 1 THEN 'Senior Citizen'
        ELSE 'Non-Senior Citizen'
    END AS customer_type,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers

GROUP BY SeniorCitizen

ORDER BY churn_rate_percentage DESC;

SELECT 
    gender,
    COUNT(*) AS total_customers,
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,
    ROUND(SUM(CASE
                WHEN churn = 'Yes' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*),
            2) AS churn_rate
FROM
    customers
GROUP BY gender
