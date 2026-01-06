import sqlite3

conn = sqlite3.connect("database.db")
cursor = conn.cursor()

cursor.execute("""
CREATE TABLE IF NOT EXISTS summaries (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    summary TEXT
)
""")

def generate_summary(trip_count, total_spent):
    return f"Trips: {trip_count}, Total Spent: ₹{total_spent}"

print("Local backend running")
