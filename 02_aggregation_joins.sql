-- Part A - Task 4: Aggregation and Joins

-- (a) INNER JOIN, GROUP BY and HAVING
SELECT
    s.category,
    SUM(ws.units_sold) AS total_units,
    SUM(ws.stockout_days) AS total_stockout_days
FROM weekly_sales ws
INNER JOIN skus s
    ON ws.sku_id = s.sku_id
GROUP BY s.category
HAVING SUM(ws.units_sold) > 300000
ORDER BY total_units DESC;


-- (b) LEFT JOIN: Identify SKUs without sales history
SELECT
    s.sku_id,
    s.sku_name,
    COUNT(ws.week_no) AS sku_weeks
FROM skus s
LEFT JOIN weekly_sales ws
    ON s.sku_id = ws.sku_id
GROUP BY s.sku_id, s.sku_name
ORDER BY sku_weeks ASC, s.sku_id ASC;


-- (c) Stock-out incidence by season using two CTEs
WITH season_totals AS (
    SELECT
        c.season,
        COUNT(*) AS total
    FROM weekly_sales ws
    JOIN calendar_weeks c
        ON ws.week_no = c.week_no
    GROUP BY c.season
),
season_affected AS (
    SELECT
        c.season,
        COUNT(*) AS affected
    FROM weekly_sales ws
    JOIN calendar_weeks c
        ON ws.week_no = c.week_no
    WHERE ws.stockout_days > 0
    GROUP BY c.season
)
SELECT
    t.season,
    t.total,
    a.affected,
    ROUND(a.affected * 100.0 / t.total, 2)
        AS incidence_pct
FROM season_totals t
JOIN season_affected a
    ON t.season = a.season
ORDER BY t.season;