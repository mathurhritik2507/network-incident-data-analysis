-- Read-only daily dashboard dataset for simulated incidents.
-- One row per observed calendar day; missing days are not zero-filled.
-- Average is computed from individual events, not rounded group averages.
-- Escalated records are included in the recorded resolution-time metric;
-- this is not a resolved-only MTTR or an SLA compliance measure.
SELECT
    "date"::date AS incident_date,
    COUNT(*) AS incident_count,
    COUNT(*) FILTER (WHERE severity IN ('High', 'Critical')) AS high_critical_count,
    COUNT(*) FILTER (WHERE status = 'Escalated') AS escalated_count,
    ROUND(AVG(resolution_time_minutes), 2) AS avg_recorded_resolution_minutes
FROM incident_events
GROUP BY "date"::date
ORDER BY incident_date;
