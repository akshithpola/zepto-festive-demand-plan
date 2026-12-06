import sqlite3

conn = sqlite3.connect("zepto_festive.db")

with open("04_plan.sql", "r", encoding="utf-8") as f:
    sql = f.read()

# Remove SQL comment lines
sql = "\n".join(
    line for line in sql.splitlines()
    if not line.strip().startswith("--")
)

queries = [
    q.strip() for q in sql.split(";")
    if q.strip()
]

for i, query in enumerate(queries, start=1):
    cursor = conn.execute(query)
    rows = cursor.fetchall()
    columns = [d[0] for d in cursor.description]

    print("\nQuery", i)
    print("Rows:", len(rows))
    print("Column count:", len(columns))
    print("Columns:", columns)

conn.close()