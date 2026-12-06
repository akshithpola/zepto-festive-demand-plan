-- Part A - Task 8: Database Indexing
-- Verified execution plans:
--
-- Before indexing:
-- SCAN weekly_sales
--
-- After indexing:
-- SEARCH weekly_sales USING INDEX idx_ws_sku (sku_id=?)
--
-- The sku_id column is suitable for indexing because
-- it is frequently used in filtering and join operations,
-- allowing SQLite to locate matching records without
-- scanning the entire weekly_sales table.
-- Query execution plan before creating the index
EXPLAIN QUERY PLAN
SELECT *
FROM weekly_sales
WHERE sku_id = 13;


-- Create an index on sku_id
CREATE INDEX idx_ws_sku
ON weekly_sales(sku_id);


-- Query execution plan after creating the index
EXPLAIN QUERY PLAN
SELECT *
FROM weekly_sales
WHERE sku_id = 13;