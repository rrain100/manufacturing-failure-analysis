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

-- Determine failure rates from feature risks
CREATE TABLE mart_feature_risk AS
SELECT
	high_torque_flag,
    high_wear_flag,
    high_temp_flag,
    COUNT(*) AS total_observations,
    SUM(machine_failure) AS total_failures,
    ROUND(SUM(machine_failure) / COUNT(*) * 100, 2) AS failure_rate_percent
FROM maintenance_engineered
GROUP BY high_torque_flag, high_wear_flag, high_temp_flag
ORDER BY failure_rate_percent DESC;

SELECT *
FROM mart_feature_risk;

-- Create executive summary table
CREATE TABLE mart_overall_summary AS
SELECT
	COUNT(*) AS total_records,
    SUM(machine_failure) AS total_failures,
    ROUND(SUM(machine_failure) / COUNT(*) * 100, 1) AS overall_failure_rate_percent,
    ROUND(AVG(temp_delta), 1) AS avg_temp_delta,
    ROUND(AVG(torque_nm), 1) AS avg_torque,
    ROUND(AVG(tool_wear), 0) AS avg_tool_wear
FROM maintenance_engineered;

SELECT *
FROM mart_overall_summary;

-- Rolling risk segmentation table
CREATE TABLE risk_score_staging AS
SELECT *,
	(high_torque_flag + high_wear_flag + high_temp_flag) as risk_score
FROM maintenance_engineered;

CREATE TABLE mart_failure_by_risk_score AS
SELECT
	risk_score,
    COUNT(*) AS total_records,
    SUM(machine_failure) AS total_failures,
    ROUND(SUM(machine_failure) / COUNT(*) * 100, 1) AS failure_rate_percent
FROM risk_score_staging
GROUP BY risk_score
ORDER BY risk_score DESC;

SELECT *
FROM mart_failure_by_risk_score;
