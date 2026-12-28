# Airline Operations Analysis

In this project, I analysed flight operations to understand on-time performance, departure delays, cancellations and passenger load factor. I used **Excel, PostgreSQL and Power BI** to explore the data and highlight operational patterns. A flight is treated as delayed when it departs more than 15 minutes after its scheduled departure.

<img width="1666" height="938" alt="image" src="https://github.com/user-attachments/assets/5a121be8-da50-47e2-ab7d-6669d1c8f45c" />

<img width="1644" height="942" alt="image" src="https://github.com/user-attachments/assets/997c2242-d272-4753-89b8-1189528ebc83" />

## Dataset

The practice data contains 5,000 flights, 5,000 passenger records and 2,723 delay records, covering January to October 2026.

## What I worked on

- **Excel:** joined tables with VLOOKUP and created summaries using COUNTIFS and AVERAGEIFS.
- **PostgreSQL:** created three related tables and a `flight_analysis` view, then wrote operational queries using joins, window functions and a CTE.
- **Power BI:** built a four-page dashboard covering the overview, delays, aircraft and routes.

## Selected findings

- **4,771** flights were completed and **229** were cancelled (4.58%).
- Average load factor on completed flights was **82.4%**.
- Main reported delay reasons were late arrival of aircraft (782), weather (686) and air traffic control (472).
- BOM–DEL was the busiest route, with 494 flights.
- BOM and HYD recorded the highest average departure delays in the report.

## What the findings suggest

1. Test longer turnaround times where late-arriving aircraft contribute to delays.
2. Review ground-handling processes at BOM and HYD.
3. Monitor cancellation rates by route and investigate routes with higher rates.

## Dashboard previews

Any dashboard screenshots shared for this project are **selected previews only**. They do not show every page, chart or visual. The Power BI file contains the full four-page dashboard.

## Project files

- Excel workbook: `Airline_Operations_Dashboard_fixed.xlsx`
- SQL analysis: [Airline_Analytics.sql](sql/Airline_Analytics.sql)
- Power BI dashboard: `Aieline_analyics_dashboard.pbix`
- PDF report: `Airline_Report.pdf`

**Data note:** This is practice data. Aircraft types with relatively few flights should be compared cautiously.
