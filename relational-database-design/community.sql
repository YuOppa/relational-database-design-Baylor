-- Independent, reduced illustration of a service-assignment relationship.
PRAGMA foreign_keys = ON;
BEGIN;
CREATE TABLE volunteer (id INTEGER PRIMARY KEY) STRICT;
CREATE TABLE resident (id INTEGER PRIMARY KEY) STRICT;
CREATE TABLE service (
  id INTEGER PRIMARY KEY,
  category TEXT NOT NULL UNIQUE
) STRICT;
CREATE TABLE assignment (
  volunteer_id INTEGER NOT NULL REFERENCES volunteer(id),
  resident_id INTEGER NOT NULL REFERENCES resident(id),
  service_id INTEGER NOT NULL REFERENCES service(id),
  service_date TEXT NOT NULL,
  minutes INTEGER NOT NULL CHECK (minutes > 0),
  PRIMARY KEY (volunteer_id, resident_id, service_id, service_date)
) STRICT;
INSERT INTO volunteer VALUES (1), (2);
INSERT INTO resident VALUES (1), (2);
INSERT INTO service VALUES (1, 'Transport'), (2, 'Tutoring'), (3, 'Translation');
INSERT INTO assignment VALUES (1, 1, 1, '2025-01-02', 45),
 (2, 1, 2, '2025-01-05', 60), (1, 2, 1, '2025-01-04', 30);
CREATE VIEW service_summary AS
SELECT s.category, COUNT(DISTINCT a.resident_id) AS residents,
       COALESCE(SUM(a.minutes), 0) AS total_minutes
FROM service AS s LEFT JOIN assignment AS a ON a.service_id=s.id
GROUP BY s.id, s.category;
COMMIT;
