SELECT *
FROM maintenance_clean;

CREATE TABLE maintenance_engineered
LIKE maintenance_clean;

INSERT maintenance_engineered
SELECT *
FROM maintenance_clean;

SELECT *
FROM maintenance_engineered;

-- Add temperature delta
SELECT *, ROUND((process_temp_k - air_temp_k), 1) as temp_delta
FROM maintenance_engineered;

ALTER TABLE maintenance_engineered
ADD temp_delta double;

UPDATE maintenance_engineered
SET temp_delta = ROUND((process_temp_k - air_temp_k), 1);

-- Add flags
ALTER TABLE maintenance_engineered
ADD COLUMN high_torque_flag TINYINT(1),
ADD COLUMN high_wear_flag TINYINT(1),
ADD COLUMN rpm_band VARCHAR(10);

ALTER TABLE maintenance_engineered
ADD COLUMN high_temp_flag TINYINT(1);

UPDATE maintenance_engineered
CROSS JOIN (
	SELECT
		AVG(torque_nm) as avg_torque,
        AVG(tool_wear) as avg_wear,
        AVG(process_temp_k) as avg_temp
	FROM maintenance_engineered
) stats
SET
	maintenance_engineered.high_torque_flag = CASE
		WHEN maintenance_engineered.torque_nm > stats.avg_torque THEN 1
        ELSE 0
	END,
    
    maintenance_engineered.high_wear_flag = CASE
		WHEN maintenance_engineered.tool_wear > stats.avg_wear THEN 1
        ELSE 0
	END,
    
    maintenance_engineered.high_temp_flag = CASE
		WHEN maintenance_engineered.process_temp_k > stats.avg_temp THEN 1
        ELSE 0
	END,
    
    maintenance_engineered.rpm_band = CASE
		WHEN maintenance_engineered.rot_speed_rpm < 1300 THEN 'Low'
        WHEN maintenance_engineered.rot_speed_rpm BETWEEN 1300 AND 1600 THEN 'Mid'
        ELSE 'High'
	END;

ALTER TABLE maintenance_engineered
ADD COLUMN risk_score INT;

UPDATE maintenance_engineered
SET risk_score =
	high_torque_flag + high_wear_flag + high_temp_flag;

SELECT *
FROM maintenance_engineered;