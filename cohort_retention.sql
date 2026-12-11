-- Customer Cohort Retention Analysis (Monthly Cohorts)
WITH customer_orders AS (
    SELECT DISTINCT
        CustomerID AS customer_id,
        DATE_TRUNC('month', InvoiceDate) AS order_month
    FROM transactions
    WHERE CustomerID IS NOT NULL
      AND Quantity > 0
),
cohort_base AS (
    SELECT
        customer_id,
        order_month,
        MIN(order_month) OVER (PARTITION BY customer_id) AS cohort_month
    FROM customer_orders
),
cohort_activity AS (
    SELECT
        cohort_month,
        (
            (EXTRACT(YEAR FROM order_month) - EXTRACT(YEAR FROM cohort_month)) * 12
            + (EXTRACT(MONTH FROM order_month) - EXTRACT(MONTH FROM cohort_month))
        )::INT AS month_number,
        COUNT(DISTINCT customer_id) AS active_customers
    FROM cohort_base
    GROUP BY 1, 2
),
cohort_sizes AS (
    SELECT
        cohort_month,
        active_customers AS cohort_size
    FROM cohort_activity
    WHERE month_number = 0
)
SELECT
    a.cohort_month,
    s.cohort_size,
    a.month_number,
    a.active_customers,
    ROUND((a.active_customers::NUMERIC / NULLIF(s.cohort_size, 0)) * 100, 2) AS retention_pct
FROM cohort_activity a
JOIN cohort_sizes s
  ON a.cohort_month = s.cohort_month
ORDER BY a.cohort_month, a.month_number;
