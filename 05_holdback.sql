-- Part A - Task 7: Hold-back Check

-- Baseline: Clean weeks from 73 to 84
-- Actual: All weeks from 85 to 88
-- Verified hold-back results:
-- Dry Fruits & Gifting: 5 SKUs, -3.37%
-- Pooja & Decor: 6 SKUs, -2.77%
-- Snacks & Beverages: 4 SKUs, -1.15%
-- Sweets & Mithai: 5 SKUs, +2.12%
--
-- Category-level average gaps range from -3.37%
-- to +2.12%, suggesting the baseline method is
-- a reasonable starting point for demand planning.
--
-- Actual sales include stock-out weeks and may
-- understate true customer demand.
-- Category averages may hide individual SKU errors.
-- This check does not validate festive uplift accuracy.
WITH holdback_baseline AS (
    SELECT
        sku_id,
        AVG(units_sold) AS baseline_units
    FROM weekly_sales
    WHERE week_no BETWEEN 73 AND 84
        AND stockout_days = 0
    GROUP BY sku_id
),
holdback_actual AS (
    SELECT
        sku_id,
        AVG(units_sold) AS actual_units
    FROM weekly_sales
    WHERE week_no BETWEEN 85 AND 88
    GROUP BY sku_id
),
sku_gaps AS (
    SELECT
        s.sku_id,
        s.category,
        b.baseline_units,
        a.actual_units,
        (a.actual_units - b.baseline_units)
            * 100.0 / b.baseline_units AS gap_pct
    FROM holdback_baseline b
    JOIN holdback_actual a
        ON b.sku_id = a.sku_id
    JOIN skus s
        ON b.sku_id = s.sku_id
)
SELECT
    category,
    COUNT(sku_id) AS sku_count,
    ROUND(AVG(gap_pct), 2) AS avg_gap_pct
FROM sku_gaps
GROUP BY category
ORDER BY category;