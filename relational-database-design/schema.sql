-- SQLite reconstruction of the airline workbook. Run in a new database.
PRAGMA foreign_keys = ON;
BEGIN;
CREATE TABLE terminal (
  terminal_id TEXT PRIMARY KEY NOT NULL,
  gates INTEGER NOT NULL CHECK(gates >= 0)
) STRICT;
CREATE TABLE airline (
  airline_id TEXT PRIMARY KEY NOT NULL,
  name TEXT NOT NULL,
  terminal_id TEXT NOT NULL REFERENCES terminal(terminal_id)
) STRICT;
CREATE TABLE departures (
  flight_date TEXT NOT NULL,
  airline_id TEXT NOT NULL REFERENCES airline(airline_id),
  flights INTEGER NOT NULL CHECK(flights >= 0),
  PRIMARY KEY(flight_date,airline_id)
) STRICT;
COMMIT;
