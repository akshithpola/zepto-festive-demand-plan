import sqlite3

def fetch_rows(sql):
    conn = sqlite3.connect("zepto_festive.db")
    conn.row_factory = sqlite3.Row
    rows = [dict(r) for r in conn.execute(sql).fetchall()]
    conn.close()
    return rows

# ---- write your code below this line ----

# Task 2: Load historical sales rows

rows = fetch_rows("""
SELECT w.week_no, w.sku_id, s.category,
       w.units_sold, w.stockout_days, c.season
FROM weekly_sales w
JOIN skus s ON w.sku_id = s.sku_id
JOIN calendar_weeks c ON w.week_no = c.week_no
""")


# Task 3: Define helper functions

def clean_values(rows, sku_id, first_week, last_week):
    values = []

    for row in rows:
        if (
            row["sku_id"] == sku_id
            and first_week <= row["week_no"] <= last_week
            and row["stockout_days"] == 0
        ):
            values.append(row["units_sold"])

    return values


def mean_of(values):
    return sum(values) / len(values)


# Initialize variables

failures = 0
lines = []

sku_ids = []
sku_categories = {}

for row in rows:
    sku_id = row["sku_id"]

    if sku_id not in sku_ids:
        sku_ids.append(sku_id)

    sku_categories[sku_id] = row["category"]

sku_ids.sort()


# Task 4: Cross-check every SKU baseline

sql_baselines = fetch_rows("""
SELECT sku_id, ROUND(AVG(units_sold), 2) AS b
FROM weekly_sales
WHERE week_no BETWEEN 77 AND 88
    AND stockout_days = 0
GROUP BY sku_id
""")

baseline_lookup = {}

for row in sql_baselines:
    baseline_lookup[row["sku_id"]] = row["b"]

for sku_id in sku_ids:
    values = clean_values(rows, sku_id, 77, 88)

    baseline_units = round(mean_of(values), 2)
    sql_baseline = baseline_lookup[sku_id]

    if baseline_units == sql_baseline:
        status = "OK"
    else:
        status = "MISMATCH"
        failures += 1

    lines.append(
        f"SKU {sku_id} | clean weeks {len(values)} | "
        f"baseline {baseline_units:.2f} | "
        f"SQL {sql_baseline:.2f} | {status}"
    )


# Task 5: Cross-check stock-out incidence

season_totals = {}
season_stockouts = {}

for row in rows:
    season = row["season"]

    if season not in season_totals:
        season_totals[season] = 0
        season_stockouts[season] = 0

    season_totals[season] += 1

    if row["stockout_days"] > 0:
        season_stockouts[season] += 1


# Verified SQL results from Part A - Task 4(c)

sql_incidence = {
    "Festive": 22.50,
    "Regular": 6.01
}

for season in sorted(season_totals):
    incidence_pct = round(
        season_stockouts[season]
        * 100.0 / season_totals[season],
        2
    )

    if incidence_pct != sql_incidence[season]:
        failures += 1

    lines.append(
        f"{season} | stock-out incidence {incidence_pct}%"
    )


# Task 6: Cross-check category uplift

category_uplifts = {}

for sku_id in sku_ids:
    pre_values = clean_values(rows, sku_id, 25, 36)
    festive_values = clean_values(rows, sku_id, 37, 40)

    if len(pre_values) > 0 and len(festive_values) > 0:
        pre_avg = mean_of(pre_values)
        festive_avg = mean_of(festive_values)

        sku_uplift = festive_avg / pre_avg

        category = sku_categories[sku_id]

        if category not in category_uplifts:
            category_uplifts[category] = []

        category_uplifts[category].append(sku_uplift)


# Fetch SQL category uplift for comparison

sql_uplifts = fetch_rows("""
WITH bp AS (
    SELECT sku_id, AVG(units_sold) AS a
    FROM weekly_sales
    WHERE week_no BETWEEN 25 AND 36
        AND stockout_days = 0
    GROUP BY sku_id
),
fp AS (
    SELECT sku_id, AVG(units_sold) AS a
    FROM weekly_sales
    WHERE week_no BETWEEN 37 AND 40
        AND stockout_days = 0
    GROUP BY sku_id
)
SELECT s.category, AVG(fp.a / bp.a) AS u
FROM skus s
JOIN bp ON s.sku_id = bp.sku_id
JOIN fp ON s.sku_id = fp.sku_id
GROUP BY s.category
""")

sql_uplift_lookup = {}

for row in sql_uplifts:
    sql_uplift_lookup[row["category"]] = row["u"]

for category in sorted(category_uplifts):
    python_uplift = mean_of(category_uplifts[category])
    sql_uplift = sql_uplift_lookup[category]

    if abs(python_uplift - sql_uplift) < 0.0001:
        status = "OK"
    else:
        status = "MISMATCH"
        failures += 1

    lines.append(
        f"{category} | uplift {python_uplift:.4f} | "
        f"SQL {sql_uplift:.4f} | {status}"
    )


# Task 7: Final report

if failures == 0:
    lines.append("ALL CHECKS PASSED")
else:
    lines.append(f"CHECKS FAILED: {failures}")

print("\n".join(lines))