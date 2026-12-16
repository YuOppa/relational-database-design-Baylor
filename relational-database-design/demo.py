"""Reproduce the report and check data integrity in a temporary in-memory database."""
from pathlib import Path
import sqlite3

def sql(name):
    return Path(__file__).with_name(name + ".sql").read_text(encoding="utf-8")

def main():
    db = sqlite3.connect(":memory:")
    db.executescript(sql("schema"))
    db.executescript(sql("sample"))
    rows = db.execute(sql("report")).fetchall()
    assert [row[-1] for row in rows] == [62, 26, 0, 29, 20, 17]
    print("Date        Terminal  Gates  Flights")
    for day, terminal, gates, flights in rows:
        print(f"{day}  {terminal:<8}  {gates:>5}  {flights:>7}")
    for invalid in [("2014-12-11", "UA", 1), ("2014-12-13", "XX", 1),
                    ("2014-12-13", "UA", -1)]:
        try:
            db.execute("INSERT INTO departures VALUES (?,?,?)", invalid)
        except sqlite3.IntegrityError:
            continue
        raise AssertionError(f"Unexpectedly accepted {invalid}")
    db.close()
    print("Report, duplicate key, foreign key and negative count checks passed.")

if __name__ == "__main__":
    main()
