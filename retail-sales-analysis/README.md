# Retail Sales Analysis

I analysed retail sales to understand which categories, regions, products and customers drive revenue and profit. This project uses Excel, PostgreSQL and Power BI.

## Dataset
The practice dataset contains 200 customers, 60 products and 2,000 orders, covering January 2025 to November 2026.

## What I did
- **Excel:** checked duplicates and blanks, combined tables with VLOOKUP, and built summaries using SUMIFS and COUNTIFS.
- **PostgreSQL:** created relational tables and a `sales_analysis` view; wrote 10 business analysis queries using joins, aggregation, a subquery and `RANK()`.
- **Power BI:** built a three-page dashboard covering overview, products and customers, with DAX measures.

## Selected findings
- Reported revenue: **₹9,94,65,712**; reported profit: **₹2,59,46,940**.
- Electronics contributed **52.8%** of revenue.
- North and West were the highest-revenue regions in the report.
- Smart TV was a high-revenue product but had a reported margin of **14.8%**.
- The top 10 customers contributed **13.06%** of revenue.

## Recommendations
1. Review cost prices and discounts on Smart TVs and Refrigerators.
2. Test product bundles involving accessories or furniture with laptops and TVs.
3. Test campaigns in weaker cities in the East and South.

## Project files
The project is organised into `data/`, `sql/`, `powerbi/` and `reports/`.

**Data note:** This is a practice dataset. Findings demonstrate the analysis workflow and do not describe a real company.
