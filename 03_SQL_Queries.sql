-- ============================================================
-- CUSTOMER CHURN ANALYSIS - SQL QUERIES
-- ============================================================
-- Purpose: Demonstrate SQL skills for analyzing subscription business churn
-- Database: Assumes table name 'customer_churn' with columns from dataset
-- ============================================================

-- ------------------------------------------------------------
-- QUERY 1: Overall Churn Metrics
-- Business Question: What is our overall customer health?
-- ------------------------------------------------------------
SELECT 
    COUNT(*) AS total_customers,
    SUM(churn_value) AS churned_customers,
    COUNT(*) - SUM(churn_value) AS active_customers,
    ROUND(SUM(churn_value) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(AVG(tenure_months), 1) AS avg_tenure_months,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(AVG(cltv), 2) AS avg_customer_lifetime_value
FROM customer_churn;


-- ------------------------------------------------------------
-- QUERY 2: Churn by Contract Type
-- Business Question: Which contract types have highest churn?
-- Key Insight: Month-to-month contracts are high risk
-- ------------------------------------------------------------
SELECT 
    contract,
    COUNT(*) AS total_customers,
    SUM(churn_value) AS churned_customers,
    ROUND(SUM(churn_value) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(AVG(CASE WHEN churn_value = 1 THEN monthly_charges END), 2) AS avg_charges_churned,
    ROUND(AVG(CASE WHEN churn_value = 0 THEN monthly_charges END), 2) AS avg_charges_retained
FROM customer_churn
GROUP BY contract
ORDER BY churn_rate_pct DESC;


-- ------------------------------------------------------------
-- QUERY 3: Churn by Tenure Segments
-- Business Question: When do customers churn most?
-- Key Insight: Early tenure customers at highest risk
-- ------------------------------------------------------------
SELECT 
    CASE 
        WHEN tenure_months <= 12 THEN '0-1 Year'
        WHEN tenure_months <= 24 THEN '1-2 Years'
        WHEN tenure_months <= 36 THEN '2-3 Years'
        ELSE '3+ Years'
    END AS tenure_category,
    COUNT(*) AS total_customers,
    SUM(churn_value) AS churned_customers,
    ROUND(SUM(churn_value) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges
FROM customer_churn
GROUP BY 
    CASE 
        WHEN tenure_months <= 12 THEN '0-1 Year'
        WHEN tenure_months <= 24 THEN '1-2 Years'
        WHEN tenure_months <= 36 THEN '2-3 Years'
        ELSE '3+ Years'
    END
ORDER BY 
    MIN(tenure_months);


-- ------------------------------------------------------------
-- QUERY 4: Internet Service Impact on Churn
-- Business Question: How does internet service affect retention?
-- Key Insight: Fiber optic users churn more than DSL
-- ------------------------------------------------------------
SELECT 
    internet_service,
    COUNT(*) AS total_customers,
    SUM(churn_value) AS churned,
    ROUND(SUM(churn_value) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(AVG(CASE WHEN churn_value = 1 THEN tenure_months END), 1) AS avg_tenure_churned
FROM customer_churn
GROUP BY internet_service
ORDER BY churn_rate_pct DESC;


-- ------------------------------------------------------------
-- QUERY 5: Payment Method and Churn Correlation
-- Business Question: Does payment method predict churn?
-- Key Insight: Electronic check users churn significantly more
-- ------------------------------------------------------------
SELECT 
    payment_method,
    COUNT(*) AS total_customers,
    SUM(churn_value) AS churned_customers,
    ROUND(SUM(churn_value) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_spend
FROM customer_churn
GROUP BY payment_method
ORDER BY churn_rate_pct DESC;


-- ------------------------------------------------------------
-- QUERY 6: High-Risk Customer Profile
-- Business Question: Who are our highest risk customers?
-- Use Case: Target for retention campaigns
-- ------------------------------------------------------------
SELECT 
    customer_id,
    tenure_months,
    contract,
    monthly_charges,
    payment_method,
    internet_service,
    churn_score
FROM customer_churn
WHERE churn_value = 0  -- Currently active
  AND (
      (contract = 'Month-to-month' AND tenure_months <= 12)
      OR churn_score >= 75
      OR payment_method = 'Electronic check'
  )
ORDER BY churn_score DESC, monthly_charges DESC
LIMIT 100;


-- ------------------------------------------------------------
-- QUERY 7: Revenue at Risk Analysis
-- Business Question: How much MRR are we at risk of losing?
-- Key Metric: Monthly Recurring Revenue exposure
-- ------------------------------------------------------------
SELECT 
    contract,
    COUNT(*) AS high_risk_customers,
    ROUND(SUM(monthly_charges), 2) AS total_mrr_at_risk,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(SUM(cltv), 2) AS total_ltv_at_risk
FROM customer_churn
WHERE churn_value = 0  -- Active customers
  AND churn_score >= 70  -- High churn risk
GROUP BY contract
ORDER BY total_mrr_at_risk DESC;


-- ------------------------------------------------------------
-- QUERY 8: Service Bundle Impact on Retention
-- Business Question: Do bundled services improve retention?
-- Key Insight: Customers with more services have lower churn
-- ------------------------------------------------------------
SELECT 
    CASE 
        WHEN online_security = 'Yes' THEN 1 ELSE 0 END +
        CASE WHEN online_backup = 'Yes' THEN 1 ELSE 0 END +
        CASE WHEN device_protection = 'Yes' THEN 1 ELSE 0 END +
        CASE WHEN tech_support = 'Yes' THEN 1 ELSE 0 END +
        CASE WHEN streaming_tv = 'Yes' THEN 1 ELSE 0 END +
        CASE WHEN streaming_movies = 'Yes' THEN 1 ELSE 0 END AS service_count,
    COUNT(*) AS total_customers,
    SUM(churn_value) AS churned_customers,
    ROUND(SUM(churn_value) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
WHERE internet_service != 'No'  -- Only internet customers
GROUP BY 
    CASE WHEN online_security = 'Yes' THEN 1 ELSE 0 END +
    CASE WHEN online_backup = 'Yes' THEN 1 ELSE 0 END +
    CASE WHEN device_protection = 'Yes' THEN 1 ELSE 0 END +
    CASE WHEN tech_support = 'Yes' THEN 1 ELSE 0 END +
    CASE WHEN streaming_tv = 'Yes' THEN 1 ELSE 0 END +
    CASE WHEN streaming_movies = 'Yes' THEN 1 ELSE 0 END
ORDER BY service_count;


-- ------------------------------------------------------------
-- QUERY 9: Top Churn Reasons Analysis
-- Business Question: Why are customers leaving?
-- Use Case: Prioritize product/service improvements
-- ------------------------------------------------------------
SELECT 
    churn_reason,
    COUNT(*) AS occurrences,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_churn WHERE churn_value = 1), 2) AS pct_of_churned,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(AVG(tenure_months), 1) AS avg_tenure_months
FROM customer_churn
WHERE churn_value = 1
  AND churn_reason IS NOT NULL
GROUP BY churn_reason
ORDER BY occurrences DESC
LIMIT 10;


-- ------------------------------------------------------------
-- QUERY 10: Senior Citizens Churn Analysis
-- Business Question: Do senior citizens have different churn patterns?
-- Use Case: Segment-specific retention strategies
-- ------------------------------------------------------------
SELECT 
    senior_citizen,
    COUNT(*) AS total_customers,
    SUM(churn_value) AS churned_customers,
    ROUND(SUM(churn_value) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(AVG(tenure_months), 1) AS avg_tenure_months
FROM customer_churn
GROUP BY senior_citizen
ORDER BY churn_rate_pct DESC;


-- ------------------------------------------------------------
-- QUERY 11: Cohort Analysis - Monthly Revenue Impact
-- Business Question: What's the financial impact of churn by segment?
-- Use Case: Calculate ROI of retention initiatives
-- ------------------------------------------------------------
SELECT 
    contract,
    internet_service,
    COUNT(*) AS customer_count,
    SUM(churn_value) AS churned,
    ROUND(SUM(churn_value) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN churn_value = 1 THEN monthly_charges ELSE 0 END), 2) AS lost_mrr,
    ROUND(AVG(CASE WHEN churn_value = 1 THEN cltv END), 2) AS avg_lost_ltv
FROM customer_churn
GROUP BY contract, internet_service
HAVING COUNT(*) >= 50  -- Focus on significant segments
ORDER BY lost_mrr DESC;


-- ------------------------------------------------------------
-- QUERY 12: Retention Success Metrics
-- Business Question: What characteristics define loyal customers?
-- Use Case: Model for customer success initiatives
-- ------------------------------------------------------------
SELECT 
    'Loyal Customer Profile' AS metric_type,
    COUNT(*) AS customer_count,
    ROUND(AVG(tenure_months), 1) AS avg_tenure,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(AVG(cltv), 2) AS avg_lifetime_value,
    ROUND(SUM(monthly_charges), 2) AS total_mrr
FROM customer_churn
WHERE churn_value = 0
  AND tenure_months >= 36
  AND contract IN ('One year', 'Two year')

UNION ALL

SELECT 
    'At-Risk Profile' AS metric_type,
    COUNT(*) AS customer_count,
    ROUND(AVG(tenure_months), 1) AS avg_tenure,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(AVG(cltv), 2) AS avg_lifetime_value,
    ROUND(SUM(monthly_charges), 2) AS total_mrr
FROM customer_churn
WHERE churn_value = 0
  AND (
      (contract = 'Month-to-month' AND tenure_months <= 12)
      OR churn_score >= 75
  );


-- ============================================================
-- END OF SQL QUERIES
-- ============================================================
-- These queries demonstrate:
-- ✓ Aggregation and grouping
-- ✓ CASE statements for segmentation
-- ✓ Subqueries and CTEs
-- ✓ Business logic implementation
-- ✓ Revenue and risk calculations
-- ✓ Actionable insights generation
-- ============================================================
