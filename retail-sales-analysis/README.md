# Retail Sales Analysis

For this project, I explored retail sales data to understand which categories, regions, products and customers contribute most to revenue and profit. I used **Excel, PostgreSQL and Power BI** to take the analysis from raw data to business findings. Image shown below is the part of dashboard.

<img width="1672" height="938" alt="image" src="https://github.com/user-attachments/assets/8cbe384b-2acf-4e6e-89dc-a4139f669ccc" />


## Dataset

The practice dataset contains 200 customers, 60 products and 2,000 orders, covering January 2025 to November 2026.

## What I worked on

- **Excel:** checked duplicates and blank values, combined tables with VLOOKUP, and created summaries using SUMIFS and COUNTIFS.
- **PostgreSQL:** created relational tables and a `sales_analysis` view, then wrote 10 business analysis queries using joins, aggregations, a subquery and `RANK()`.
- **Power BI:** built a three-page dashboard covering the overall sales picture, product performance and customer performance.

## Selected findings

- Reported revenue: **₹9,94,65,712**; reported profit: **₹2,59,46,940**.
- Electronics contributed **52.8%** of revenue.
- North and West were the highest-revenue regions in the report.
- Smart TV generated strong revenue but had a reported margin of **14.8%**.
- The top 10 customers contributed **13.06%** of revenue.

## What the findings suggest

1. Review cost prices and discounting for Smart TVs and Refrigerators.
2. Test product bundles that pair accessories or furniture with laptops and TVs.
3. Explore targeted campaigns in weaker cities across the East and South.

## Dashboard previews

Any dashboard screenshots shared for this project are **selected previews only**. They show some parts of the dashboard, not every page, chart or visual. The Power BI file contains the full three-page dashboard.

## Project files

- Excel workbook: `Retail_Analytics_Dashboard (3).xlsx`
- SQL analysis: [Retail_Analytics.sql](sql/Retail_Analytics.sql)
- Power BI dashboard: `Retail_Analytics_PowerBI_Dashboard-1.pbix`
- PDF report: `Retail_Report.pdf`

**Data note:** This is a practice dataset. The results demonstrate an analysis workflow and do not describe a real company.
