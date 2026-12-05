-- Database verification
-- Verified results:
-- Total SKUs: 21
-- Total calendar weeks: 92
-- Total weekly sales: 1760
-- Total committed orders: 20
-- Festive weeks: 8
-- Regular weeks: 84

SELECT COUNT(*) AS total_skus
FROM skus;

SELECT COUNT(*) AS total_calendar_weeks
FROM calendar_weeks;

SELECT COUNT(*) AS total_weekly_sales
FROM weekly_sales;

SELECT COUNT(*) AS total_committed_orders
FROM committed_orders;

SELECT season, COUNT(*) AS total_weeks
FROM calendar_weeks
GROUP BY season;