import csv
import sqlite3

# Read both exported CSV files
with open("sku_plan.csv", encoding="utf-8") as file:
    reader = csv.DictReader(file)
    plan_headers = reader.fieldnames
    plan = list(reader)

with open("focus_weeks.csv", encoding="utf-8") as file:
    reader = csv.DictReader(file)
    focus_headers = reader.fieldnames
    focus = list(reader)

# Validate column names
assert plan_headers == [
    "sku_id",
    "sku_name",
    "category",
    "clean_weeks",
    "baseline_units",
    "category_uplift",
    "planned_weekly_units",
    "committed_weekly_units"
]

assert focus_headers == [
    "week_no",
    "sku_id",
    "sku_name",
    "category",
    "units_sold"
]

# Validate row counts
assert len(plan) == 20
assert len(focus) == 92

# Validate plan SKU IDs and ordering
assert [int(r["sku_id"]) for r in plan] == list(range(1, 21))

# Validate focus SKU IDs
focus_ids = {int(row["sku_id"]) for row in focus}
assert focus_ids == {1, 6, 10, 11, 13, 17, 19, 20}

# Validate week range and ordering
assert all(77 <= int(r["week_no"]) <= 88 for r in focus)

keys = [
    (int(r["sku_id"]), int(r["week_no"]))
    for r in focus
]

assert keys == sorted(keys)
assert len(keys) == len(set(keys))

# Validate planned weekly units
plan_by_id = {
    int(row["sku_id"]): row
    for row in plan
}

assert float(plan_by_id[17]["planned_weekly_units"]) == 3215
assert float(plan_by_id[19]["planned_weekly_units"]) == 3289

# Validate category uplift
expected_uplifts = {
    "Dry Fruits & Gifting": 2.0771,
    "Pooja & Decor": 3.0651,
    "Snacks & Beverages": 1.4270,
    "Sweets & Mithai": 2.4028
}

for row in plan:
    assert float(row["category_uplift"]) == expected_uplifts[row["category"]]

# Confirm focus rows are clean weeks in the database
conn = sqlite3.connect("zepto_festive.db")

for row in focus:
    result = conn.execute(
        """
        SELECT units_sold, stockout_days
        FROM weekly_sales
        WHERE sku_id = ? AND week_no = ?
        """,
        (int(row["sku_id"]), int(row["week_no"]))
    ).fetchone()

    assert result == (int(row["units_sold"]), 0)

conn.close()

print("sku_plan.csv: 20 rows, 8 columns - PASS")
print("focus_weeks.csv: 92 rows, 5 columns - PASS")
print("SKU IDs and ordering - PASS")
print("Focus List - PASS")
print("Planned weekly units - PASS")
print("Category uplift values - PASS")
print("Clean-week verification - PASS")
print("ALL CSV VALIDATION CHECKS PASSED")