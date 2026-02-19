SELECT *
FROM maintenance_engineered;

-- Determine failure rates by machine type
CREATE TABLE mart_failure_by_machine_type AS
SELECT
    product_type,
    COUNT(*) AS total_observations,
    SUM(machine_failure) AS total_failures,
    ROUND(SUM(machine_failure) / COUNT(*) * 100, 2) AS failure_rate_percent
FROM maintenance_engineered
GROUP BY product_type;

SELECT *
FROM mart_failure_by_machine_type;

-- Determine failure rates among each rpm band
CREATE TABLE mart_failure_by_rpm_band AS
SELECT
	rpm_band,
    COUNT(*) AS total_observations,
    SUM(machine_failure) as total_failures,
    ROUND (SUM(machine_failure)/COUNT(*) * 100, 2) AS failure_rate_percent
FROM maintenance_engineered
GROUP BY rpm_band
ORDER BY failure_rate_percent DESC;

SELECT *
FROM mart_failure_by_rpm_band;

