# HR Attrition Analysis

For this project, I explored employee headcount, salary, attendance and exits to understand workforce patterns and where attrition is higher. I used **Excel, PostgreSQL and Power BI** to clean, analyse and present the data.

## Dataset

The practice dataset contains 1,000 employees, 6,000 attendance records and 150 attrition records.

## What I worked on

- **Data cleaning:** removed 894 attendance records dated before an employee joined or after their exit, leaving 5,106 records.
- **Excel:** combined data using INDEX/MATCH and created summaries with COUNTIFS and SUMIFS.
- **PostgreSQL:** created three linked tables and wrote 15 queries using joins, GROUP BY and window functions.
- **Power BI:** built a three-page dashboard covering workforce, attrition, attendance and salary.

## Selected findings

- **150 of 1,000 employees** left (15%); overall attendance was **86.47%**.
- IT and HR had the highest reported attrition; Sales had the lowest.
- Leading exit reasons included Higher Studies (24), Career Change (23) and Compensation (23).
- The 40–49 age group had the most exits (46).

## What the findings suggest

1. Investigate exit reasons in IT and HR and review pay and career-growth paths.
2. Consider study support and internal role changes.
3. Review leave and workload in HR, which had the lowest attendance in the report.

## Dashboard previews

Any dashboard screenshots shared for this project are **selected previews only**. They do not show every page, chart or visual. The Power BI file contains the full three-page dashboard.

## Project files

- Excel workbook: `HR_Analytics_Dashboard_fixed.xlsx`
- SQL analysis: [HR_Analytics.sql](sql/HR_Analytics.sql)
- Power BI dashboard: `HR Analytics Dashboard.pbix`
- PDF report: `HR_Report.pdf`

**Data note:** This is practice data and should not be interpreted as workforce information from a real company.
