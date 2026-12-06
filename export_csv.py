import sqlite3
import csv

# Connect to the existing database
conn = sqlite3.connect("zepto_festive.db")

# Read SQL queries from 04_plan.sql
with open("04_plan.sql", "r", encoding="utf-8") as file:
    sql_content = file.read()

queries = [
    query.strip()
    for query in sql_content.split(";")
    if query.strip()
]

# Function to export SQL results into a CSV file
def export_csv(query, filename):
    cursor = conn.execute(query)

    headers = [column[0] for column in cursor.description]
    rows = cursor.fetchall()

    with open(filename, "w", newline="", encoding="utf-8") as file:
        writer = csv.writer(file)
        writer.writerow(headers)
        writer.writerows(rows)

    print(f"{filename} created successfully.")
    print(f"Rows: {len(rows)}")
    print(f"Columns: {len(headers)}")
    print()

# Export Query A
export_csv(queries[0], "sku_plan.csv")

# Export Query B
export_csv(queries[1], "focus_weeks.csv")

conn.close()

print("All CSV exports completed successfully.")