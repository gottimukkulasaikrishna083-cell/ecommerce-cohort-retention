# E-Commerce Customer Cohort Retention Analysis

## Project Overview
Analyzed hundreds of thousands of raw e-commerce transaction records to measure monthly customer retention across 13 cohorts (`2010-12` to `2011-12`). Compressed raw transactional data into a cohort retention matrix and visualized drop-off trends using an Excel PivotTable heatmap.

## Key Business Insights
- **Steep Month-1 Drop-Off:** Customer retention drops sharply from **100%** in Month 0 to **~11%–37%** in Month 1 across cohorts, signaling a critical need for post-purchase onboarding and second-order incentives.
- **Loyal Core Retention:** Customers who return after Month 1 stabilize between **15% and 35%** over subsequent months, with the December 2010 cohort peaking at **50.28%** in Month 11 (holiday repeat buying).

## Tools & Workflow
- **Data Aggregation:** Grouped raw order logs by customer first-purchase month (`cohort_month`) and tenure (`month_number`) to compute `retention_pct`.
- **Visualization:** Built a dynamic PivotTable matrix in Excel with conditional formatting (Green–Yellow–Red color scale) to highlight retention decay and seasonal spikes.

## Output Files
- `outputs_charts/Cohort_Retention_Heatmap.xlsx` — PivotTable retention model and source cohort table
- `outputs_charts/cohort_heatmap.png` — Exported retention matrix visual