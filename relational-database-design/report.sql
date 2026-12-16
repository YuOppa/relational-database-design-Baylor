-- Include terminals with no departures on a recorded day.
WITH days AS (SELECT DISTINCT flight_date FROM departures)
SELECT days.flight_date, t.terminal_id, t.gates, COALESCE(SUM(d.flights),0) AS flights
FROM days CROSS JOIN terminal AS t
LEFT JOIN airline AS a ON a.terminal_id=t.terminal_id
LEFT JOIN departures AS d ON d.airline_id=a.airline_id AND d.flight_date=days.flight_date
GROUP BY days.flight_date,t.terminal_id,t.gates
ORDER BY days.flight_date,t.terminal_id;
