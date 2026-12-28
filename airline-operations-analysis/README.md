# Airline Operations Analysis

I analysed flight operations to understand on-time performance, delays, cancellations and passenger load factor. The project uses Excel, PostgreSQL and Power BI. A flight is treated as delayed when it departs more than 15 minutes after its scheduled departure.

## Dataset
The practice data contains 5,000 flights, 5,000 passenger records and 2,723 delay records, covering January to October 2026.

## What I did
- **Excel:** joined the tables with VLOOKUP and created summaries using COUNTIFS and AVERAGEIFS.
- **PostgreSQL:** created three related tables and a `flight_analysis` view; wrote operational queries using joins, window functions and a CTE.
- **Power BI:** built a four-page dashboard covering overview, delays, aircraft and routes.

## Selected findings
- **4,771** flights were completed and **229** were cancelled (4.58%).
- Average load factor on completed flights was **82.4%**.
- Main reported delay reasons were late arrival of aircraft (782), weather (686) and air traffic control (472).
- BOM–DEL was the busiest route, with 494 flights.
- BOM and HYD recorded the highest average departure delays in the report.

## Recommendations
1. Test longer turnaround times where late-arriving aircraft contribute to delays.
2. Review ground handling at BOM and HYD.
3. Monitor cancellation rates by route and investigate the highest rates.

## Project files
The project is organised into `data/`, `sql/`, `powerbi/` and `reports/`.

**Data note:** This is practice data. Aircraft types with relatively few flights should be compared cautiously.
