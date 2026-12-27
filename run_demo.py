"""Run the fictional banking analytics SQL demo with Python's built-in SQLite."""
from pathlib import Path
import sqlite3

SQL = Path(__file__).with_name("banking_analytics.sql")
LABELS = ["Transfer failure by tier", "Vendor SLA monitoring", "Manual adjustments"]
EXPECTED = [
    [("Retail", 3, 2, 66.67, 200), ("Business", 3, 1, 33.33, 400)],
    [("Vendor C", 1, 0, 0.0, "Review", 15),
     ("Vendor B", 3, 2, 66.67, "Review", 60),
     ("Vendor A", 2, 2, 100.0, "Meets target", 0)],
    [(1, "Review", 2), (2, "Active", 1), (4, "Review", 1),
     (3, "Active", 0), (5, "Active", 0)],
]

def main():
    results = []
    statement = ""
    with sqlite3.connect(":memory:") as conn:
        for line in SQL.read_text(encoding="utf-8").splitlines():
            statement += line + "\n"
            if sqlite3.complete_statement(statement):
                cursor = conn.execute(statement)
                if cursor.description:
                    columns = [item[0] for item in cursor.description]
                    rows = cursor.fetchall()
                    results.append(rows)
                    print(f"\n{LABELS[len(results) - 1]}")
                    print(" | ".join(columns))
                    for row in rows:
                        print(" | ".join(map(str, row)))
                statement = ""
    if statement.strip():
        raise ValueError("Unterminated SQL statement")
    assert results == EXPECTED, f"Unexpected results: {results}"
    print("\nAll three demo result checks passed.")

if __name__ == "__main__":
    main()
