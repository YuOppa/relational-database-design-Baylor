# Relational database design


How many flights departed from each terminal on a given day? Keeping gate counts on every flight record repeats a fact about a terminal across airlines and dates. My coursework analyzed partial and transitive dependencies. This SQLite reconstruction turns the resulting three-table design into a runnable example. The original deliverables were documents and a spreadsheet.

## Run locally

Use Python 3.8+ linked to SQLite 3.37+ for STRICT tables. No external packages or server needed.

    python demo.py

The script builds an in-memory database and tests the report and three integrity constraints. Alternatively, execute schema.sql, sample.sql and report.sql in order in the same new SQLite session.

## Design

- Each **terminal** holds one gate count.
- Each **airline** references one terminal, an assumption specific to this exercise.
- Each **departures** record stores a count for one airline on one date. Both fields form its key.

The workbook repeats some airline and terminal rows. The reconstruction keeps a single copy of each key and uses ISO dates. The report preserves days with no activity for a terminal. The two sample days have 88 and 66 departures respectively. A zero here assumes complete source data. A real airport model would also need airport identifiers and time-dependent terminal assignments.

## Related team project

In the CLICC team project we modeled resident services and volunteer assignments in an entity–relationship diagram and a 20-table data dictionary. The dictionary described key relationships, types and required fields. That design was separate from this airline exercise. Shared team documents and personal records are excluded.

## Preview

Open index.html to switch between the two days without installing anything. The browser view uses the report's precomputed totals. Run demo.py to query the underlying data.

## Community service example

[community.sql](community.sql) is a new four-table illustration of one relationship in the team design. It uses invented IDs and sample dates. Each assignment aggregates minutes for one volunteer, resident and service per day. The report includes services with no assignments.

Run the tests with Python or execute the SQL in a separate, empty SQLite database and inspect the view.

    python test_community.py

```sql
SELECT * FROM service_summary ORDER BY category;
```

| Category | Residents | Total minutes |
| --- | ---: | ---: |
| Translation | 0 | 0 |
| Transport | 2 | 75 |
| Tutoring | 1 | 60 |
