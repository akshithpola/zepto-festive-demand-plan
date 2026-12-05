-- Part A - Task 3: Foundational SQL Queries

-- (a) WHERE: SKUs in Pooja & Decor
SELECT *
FROM skus
WHERE category = 'Pooja & Decor';


-- (b) DISTINCT: List of unique categories
SELECT DISTINCT category
FROM skus;


-- (c) ORDER BY and LIMIT: Three highest-priced SKUs
SELECT sku_id, sku_name, unit_price_inr
FROM skus
ORDER BY unit_price_inr DESC
LIMIT 3;


-- (d) IN: SKUs in Sweets & Mithai or Pooja & Decor
SELECT *
FROM skus
WHERE category IN ('Sweets & Mithai', 'Pooja & Decor');


-- (e) BETWEEN: SKUs priced from 100 to 300 INR
SELECT sku_id, sku_name, unit_price_inr
FROM skus
WHERE unit_price_inr BETWEEN 100 AND 300;


-- (f) LIKE: SKU names containing Box
SELECT sku_id, sku_name
FROM skus
WHERE sku_name LIKE '%Box%';


-- (g) IS NULL: SKUs without confirmed lead time
SELECT sku_id, sku_name, lead_time_days
FROM skus
WHERE lead_time_days IS NULL;


-- (h) ROUND and alias: Calculate 18% tax amount
SELECT
    sku_name,
    unit_price_inr,
    ROUND(unit_price_inr * 0.18, 2) AS tax_amount
FROM skus;