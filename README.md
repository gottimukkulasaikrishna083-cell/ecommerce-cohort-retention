# E-Commerce Customer Cohort Retention Analysis

## Project Overview
Analyzed hundreds of thousands of raw e-commerce transaction records using **SQL** and **Excel** to measure monthly customer retention across 13 cohorts (`2010-12` to `2011-12`). Transformed raw transactional logs into a cohort retention matrix and visualized drop-off trends with a PivotTable heatmap.

## Key Business Insights
- **Steep Month-1 Drop-Off:** Customer retention drops sharply from **100%** in Month 0 to **~11%–37%** in Month 1 across cohorts, signaling a critical need for post-purchase onboarding and second-order incentives.
- **Loyal Core Retention:** Customers who return after Month 1 stabilize between **15% and 35%** over subsequent months, with the December 2010 cohort peaking at **50.28%** in Month 11 (holiday repeat buying).

![Cohort Retention Heatmap](Cohort_Heatmap.png)

## Tools & Workflow
- **SQL (Data Extraction & Cohort Modeling):** Cleaned raw transaction logs, assigned each customer to their first-purchase month (`cohort_month`), calculated monthly activity tenure (`month_number`), and aggregated `cohort_size`, `active_customers`, and `retention_pct`.
- **Excel (PivotTable & Heatmap Visualization):** Imported the SQL output into Excel, built a dynamic PivotTable retention matrix, and applied conditional formatting (Green–Yellow–Red color scale) to highlight retention decay and seasonal spikes.

## Repository Files
- `Cohort_Retention_heatmap.xlsx` — Excel PivotTable retention model and SQL cohort summary output
- `Cohort_Heatmap.png` — Exported retention matrix visual
- cohort_retention.sql — SQL query used to extract and aggregate monthly customer cohorts
