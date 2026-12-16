import sqlite3
import unittest
from pathlib import Path


class ServiceTests(unittest.TestCase):
    def setUp(self):
        self.db = sqlite3.connect(":memory:")
        self.addCleanup(self.db.close)
        self.db.executescript(Path(__file__).with_name("community.sql").read_text())

    def test_summary(self):
        self.assertEqual(self.db.execute(
            "SELECT * FROM service_summary ORDER BY category").fetchall(),
            [("Translation", 0, 0), ("Transport", 2, 75), ("Tutoring", 1, 60)])

    def test_constraints(self):
        for row in [(1, 1, 1, "2025-01-02", 45), (1, 5, 1, "2025-01-03", 20),
                    (1, 1, 1, "2025-01-08", -1)]:
            with self.assertRaises(sqlite3.IntegrityError):
                self.db.execute("INSERT INTO assignment VALUES (?, ?, ?, ?, ?)", row)


if __name__ == "__main__":
    unittest.main()
