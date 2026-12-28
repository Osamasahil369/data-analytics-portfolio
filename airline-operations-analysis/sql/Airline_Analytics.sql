-- STEP 1: Create database
CREATE DATABASE airline_analytics;

-- STEP 2: Create flights table
CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(20),
    flight_date DATE,
    origin VARCHAR(50),
    destination VARCHAR(50),
    aircraft_type VARCHAR(30),
    scheduled_departure TIMESTAMP,
    actual_departure TIMESTAMP,
    scheduled_arrival TIMESTAMP,
    actual_arrival TIMESTAMP,
    flight_status VARCHAR(20)
);

-- STEP 3: Create passengers table
CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY,
    flight_id INT REFERENCES flights(flight_id),
    booking_class VARCHAR(20),
    passenger_count INT,
    seat_capacity INT
);

-- STEP 4: Create delays table
CREATE TABLE delays (
    delay_id INT PRIMARY KEY,
    flight_id INT REFERENCES flights(flight_id),
    delay_minutes INT,
    delay_reason VARCHAR(100)
);

-- Import Flights.csv first, then Passengers.csv and Delays.csv
UPDATE delays SET delay_reason = 'Air Traffic Control (ATC)' WHERE delay_reason = 'ATC';

-- STEP 6: Create operational analytical view
CREATE VIEW flight_analysis AS
SELECT
    f.flight_id,
    f.flight_number,
    f.flight_date,
    f.origin,
    f.destination,
    f.aircraft_type,
    f.flight_status,
    f.scheduled_departure,
    f.actual_departure,
    CASE
        WHEN f.flight_status = 'Cancelled' THEN NULL
        WHEN f.actual_departure IS NOT NULL
        THEN EXTRACT(EPOCH FROM (f.actual_departure - f.scheduled_departure)) / 60
        ELSE NULL
    END AS departure_delay,
    p.passenger_count,
    p.seat_capacity,
    ROUND(p.passenger_count * 100.0 / NULLIF(p.seat_capacity, 0), 2) AS load_factor,
    d.delay_reason
FROM flights f
LEFT JOIN passengers p ON f.flight_id = p.flight_id
LEFT JOIN delays d ON f.flight_id = d.flight_id;

-- DATA CLEANING & QUALITY CHECKS
SELECT flight_id, COUNT(*)
FROM flights
GROUP BY flight_id
HAVING COUNT(*) > 1;

SELECT *
FROM flights
WHERE flight_number IS NULL
   OR origin IS NULL
   OR destination IS NULL
   OR flight_status IS NULL;

SELECT *
FROM passengers
WHERE passenger_count < 0
   OR seat_capacity <= 0;

-- 15 PRACTICAL AIRLINE ANALYTICS QUERIES

-- 1. Total flights
SELECT COUNT(*) AS total_flights FROM flights;

-- 2. Completed flights
SELECT COUNT(*) AS completed_flights FROM flights WHERE flight_status = 'Completed';

-- 3. Cancelled flights
SELECT COUNT(*) AS cancelled_flights FROM flights WHERE flight_status = 'Cancelled';

-- 4. Delayed flights (departure delay > 15 minutes)
SELECT COUNT(*) AS delayed_flights FROM flight_analysis WHERE departure_delay > 15;

-- 5. Average departure delay (Completed flights)
SELECT ROUND(AVG(departure_delay), 2) AS average_delay
FROM flight_analysis WHERE flight_status = 'Completed';

-- 6. Route-wise flight count
SELECT origin, destination, COUNT(*) AS total_flights
FROM flights GROUP BY origin, destination ORDER BY total_flights DESC;

-- 7. Route-wise average delay
SELECT origin, destination, ROUND(AVG(departure_delay), 2) AS avg_delay
FROM flight_analysis WHERE flight_status = 'Completed'
GROUP BY origin, destination ORDER BY avg_delay DESC;

-- 8. Flight status distribution
SELECT flight_status, COUNT(*) AS total_flights
FROM flights GROUP BY flight_status;

-- 9. Aircraft-wise performance
SELECT aircraft_type, COUNT(*) AS total_flights, ROUND(AVG(departure_delay), 2) AS avg_delay
FROM flight_analysis WHERE flight_status = 'Completed' GROUP BY aircraft_type;

-- 10. Delay reason analysis
SELECT delay_reason, COUNT(*) AS delay_count
FROM delays GROUP BY delay_reason ORDER BY delay_count DESC;

-- 11. Monthly flight operations
SELECT DATE_TRUNC('month', flight_date)::DATE AS flight_month, COUNT(*) AS total_flights
FROM flights GROUP BY flight_month ORDER BY flight_month;

-- 12. Load factor by route
SELECT origin, destination, ROUND(AVG(load_factor), 2) AS avg_load_factor
FROM flight_analysis WHERE flight_status = 'Completed' GROUP BY origin, destination;

-- 13. Flights with delays above 30 minutes
SELECT flight_number, origin, destination, departure_delay
FROM flight_analysis WHERE departure_delay > 30 ORDER BY departure_delay DESC;

-- 14. Rank routes by average delay
SELECT origin, destination, ROUND(AVG(departure_delay), 2) AS avg_delay,
       RANK() OVER (ORDER BY AVG(departure_delay) DESC) AS delay_rank
FROM flight_analysis WHERE flight_status = 'Completed' GROUP BY origin, destination;

-- 15. On-time performance percentage
SELECT ROUND(COUNT(*) FILTER (WHERE departure_delay <= 15) * 100.0 / NULLIF(COUNT(*), 0), 2) AS otp_percentage
FROM flight_analysis WHERE flight_status = 'Completed';

-- BONUS: ADVANCED SQL EXERCISES

-- A1. Top 5 routes with highest cancellation rate
SELECT origin, destination, COUNT(*) AS total_flights,
       COUNT(*) FILTER (WHERE flight_status = 'Cancelled') AS cancelled_flights,
       ROUND(COUNT(*) FILTER (WHERE flight_status = 'Cancelled') * 100.0 / NULLIF(COUNT(*), 0), 2) AS cancellation_rate_pct
FROM flights GROUP BY origin, destination ORDER BY cancellation_rate_pct DESC LIMIT 5;

-- A2. Top 3 delay reasons
SELECT delay_reason, COUNT(*) AS delay_count
FROM delays GROUP BY delay_reason ORDER BY delay_count DESC LIMIT 3;

-- A3. Cumulative monthly flights
SELECT flight_month, monthly_flights,
       SUM(monthly_flights) OVER (ORDER BY flight_month) AS cumulative_flights
FROM (
    SELECT DATE_TRUNC('month', flight_date)::DATE AS flight_month, COUNT(*) AS monthly_flights
    FROM flights GROUP BY flight_month
) m
ORDER BY flight_month;

-- A4. Month-over-month flight comparison
SELECT flight_month, monthly_flights,
       LAG(monthly_flights) OVER (ORDER BY flight_month) AS previous_month_flights,
       monthly_flights - LAG(monthly_flights) OVER (ORDER BY flight_month) AS month_over_month_diff
FROM (
    SELECT DATE_TRUNC('month', flight_date)::DATE AS flight_month, COUNT(*) AS monthly_flights
    FROM flights GROUP BY flight_month
) m
ORDER BY flight_month;

-- A5. Flights with delays greater than the overall average delay
SELECT flight_number, origin, destination, departure_delay
FROM flight_analysis
WHERE flight_status = 'Completed'
  AND departure_delay > (
      SELECT AVG(departure_delay) FROM flight_analysis WHERE flight_status = 'Completed'
  )
ORDER BY departure_delay DESC;

-- A6. Worst-performing aircraft type
SELECT aircraft_type, COUNT(*) AS completed_flights, ROUND(AVG(departure_delay), 2) AS avg_delay
FROM flight_analysis WHERE flight_status = 'Completed'
GROUP BY aircraft_type ORDER BY avg_delay DESC LIMIT 1;

-- A7. Daily flight operations using a CTE
WITH daily_ops AS (
    SELECT flight_date, COUNT(*) AS total_flights,
           COUNT(*) FILTER (WHERE flight_status = 'Completed') AS completed_flights,
           COUNT(*) FILTER (WHERE flight_status = 'Cancelled') AS cancelled_flights
    FROM flights GROUP BY flight_date
)
SELECT * FROM daily_ops ORDER BY flight_date;

-- A8. Stored function to calculate flight delay in minutes
CREATE OR REPLACE FUNCTION calc_flight_delay(sched TIMESTAMP, actual TIMESTAMP)
RETURNS NUMERIC AS $$
BEGIN
    IF actual IS NULL OR sched IS NULL THEN RETURN NULL; END IF;
    RETURN ROUND(EXTRACT(EPOCH FROM (actual - sched)) / 60.0, 2);
END;
$$ LANGUAGE plpgsql;

-- A9. Trigger to prevent negative passenger counts
CREATE OR REPLACE FUNCTION check_passenger_count()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.passenger_count < 0 THEN
        RAISE EXCEPTION 'Passenger count cannot be negative: %', NEW.passenger_count;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_prevent_negative_passengers
BEFORE INSERT OR UPDATE ON passengers
FOR EACH ROW EXECUTE FUNCTION check_passenger_count();

-- A10. Materialized view for monthly flight performance
CREATE MATERIALIZED VIEW mv_monthly_flight_performance AS
SELECT DATE_TRUNC('month', flight_date)::DATE AS flight_month,
       COUNT(*) AS total_flights,
       COUNT(*) FILTER (WHERE flight_status = 'Completed') AS completed_flights,
       COUNT(*) FILTER (WHERE flight_status = 'Cancelled') AS cancelled_flights,
       ROUND(AVG(departure_delay) FILTER (WHERE flight_status = 'Completed'), 2) AS avg_delay,
       ROUND(AVG(load_factor) FILTER (WHERE flight_status = 'Completed'), 2) AS avg_load_factor
FROM flight_analysis
GROUP BY flight_month
ORDER BY flight_month;
