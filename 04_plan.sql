-- Part A - Task 6: Plan Table and Exports
-- Verified uplift comparison:
-- Category                 Clean weeks    All weeks
-- Dry Fruits & Gifting     2.0771         2.0073
-- Pooja & Decor            3.0651         2.8552
-- Snacks & Beverages       1.4270         1.3723
-- Sweets & Mithai          2.4028         2.2939
--
-- All-week uplift is lower across all four categories.
-- Stock-out weeks understate customer demand because
-- recorded sales are constrained by available stock.
-- Festive stock-out incidence is 22.50% compared with
-- 6.01% during regular weeks.
-- Using clean weeks reduces this downward bias in
-- festive demand estimation.
-- Pooja & Decor has the largest absolute uplift gap.
-- (a) SKU demand plan using clean weeks

WITH pre_festive AS (
    SELECT
        sku_id,
        AVG(units_sold) AS pre_festive_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 25 AND 36
        AND stockout_days = 0
    GROUP BY sku_id
),
festive AS (
    SELECT
        sku_id,
        AVG(units_sold) AS festive_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 37 AND 40
        AND stockout_days = 0
    GROUP BY sku_id
),
sku_uplift AS (
    SELECT
        p.sku_id,
        f.festive_avg / p.pre_festive_avg AS uplift
    FROM pre_festive p
    JOIN festive f
        ON p.sku_id = f.sku_id
),
category_uplift AS (
    SELECT
        s.category,
        AVG(u.uplift) AS category_uplift
    FROM sku_uplift u
    JOIN skus s
        ON u.sku_id = s.sku_id
    GROUP BY s.category
),
current_baseline AS (
    SELECT
        sku_id,
        COUNT(*) AS clean_weeks,
        AVG(units_sold) AS baseline_units
    FROM weekly_sales
    WHERE week_no BETWEEN 77 AND 88
        AND stockout_days = 0
    GROUP BY sku_id
)
SELECT
    s.sku_id,
    s.sku_name,
    s.category,
    b.clean_weeks,
    ROUND(b.baseline_units, 2) AS baseline_units,
    ROUND(u.category_uplift, 4) AS category_uplift,
    ROUND(b.baseline_units * u.category_uplift, 0)
        AS planned_weekly_units,
    c.committed_weekly_units
FROM current_baseline b
JOIN skus s
    ON b.sku_id = s.sku_id
JOIN category_uplift u
    ON s.category = u.category
JOIN committed_orders c
    ON s.sku_id = c.sku_id
ORDER BY s.sku_id;


-- (b) Clean weekly sales for the 8 Focus-List SKUs

WITH festive_totals AS (
    SELECT
        s.sku_id,
        s.category,
        SUM(ws.units_sold) AS total_units
    FROM weekly_sales ws
    JOIN skus s
        ON ws.sku_id = s.sku_id
    WHERE ws.week_no BETWEEN 37 AND 40
    GROUP BY s.sku_id, s.category
),
ranked_skus AS (
    SELECT
        sku_id,
        category,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_units DESC
        ) AS category_rank
    FROM festive_totals
),
focus_list AS (
    SELECT sku_id
    FROM ranked_skus
    WHERE category_rank <= 2
)
SELECT
    ws.week_no,
    s.sku_id,
    s.sku_name,
    s.category,
    ws.units_sold
FROM weekly_sales ws
JOIN skus s
    ON ws.sku_id = s.sku_id
JOIN focus_list f
    ON ws.sku_id = f.sku_id
WHERE ws.week_no BETWEEN 77 AND 88
    AND ws.stockout_days = 0
ORDER BY s.sku_id, ws.week_no;


-- (c) Category uplift using all weeks

WITH pre_festive_all AS (
    SELECT
        sku_id,
        AVG(units_sold) AS pre_festive_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 25 AND 36
    GROUP BY sku_id
),
festive_all AS (
    SELECT
        sku_id,
        AVG(units_sold) AS festive_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 37 AND 40
    GROUP BY sku_id
),
sku_uplift_all AS (
    SELECT
        p.sku_id,
        f.festive_avg / p.pre_festive_avg AS uplift
    FROM pre_festive_all p
    JOIN festive_all f
        ON p.sku_id = f.sku_id
)
SELECT
    s.category,
    ROUND(AVG(u.uplift), 4)
        AS category_uplift_all_weeks
FROM sku_uplift_all u
JOIN skus s
    ON u.sku_id = s.sku_id
GROUP BY s.category
ORDER BY s.category;