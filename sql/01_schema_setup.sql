SELECT *
FROM ai4i2020;

-- Create staging dataset
CREATE TABLE maintenance_staging
LIKE ai4i2020;

SELECT *
FROM maintenance_staging;

INSERT maintenance_staging
SELECT *
FROM ai4i2020;

-- Check for any duplicate data
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY `Product ID`) AS row_num
FROM maintenance_staging;

WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY `Product ID`) AS row_num
FROM maintenance_staging
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;

-- Standardize data
ALTER TABLE maintenance_staging
DROP COLUMN ï»¿UDI;

ALTER TABLE maintenance_staging
RENAME COLUMN `Product ID` to product_id;

ALTER TABLE maintenance_staging
RENAME COLUMN `Type` to product_type;

ALTER TABLE maintenance_staging
RENAME COLUMN `Air temperature [K]` to air_temp_k;

ALTER TABLE maintenance_staging
RENAME COLUMN `Process temperature [K]` to process_temp_k;

ALTER TABLE maintenance_staging
RENAME COLUMN `Rotational speed [rpm]` to rot_speed_rpm;

ALTER TABLE maintenance_staging
RENAME COLUMN `Torque [Nm]` to torque_nm;

ALTER TABLE maintenance_staging
RENAME COLUMN `Tool wear [min]` to tool_wear;

ALTER TABLE maintenance_staging
RENAME COLUMN `Machine failure` to machine_failure;

ALTER TABLE maintenance_staging
RENAME COLUMN TWF to twf;

ALTER TABLE maintenance_staging
RENAME COLUMN HDF to hdf;

ALTER TABLE maintenance_staging
RENAME COLUMN PWF to pwf;

ALTER TABLE maintenance_staging
RENAME COLUMN OSF to osf;

ALTER TABLE maintenance_staging
RENAME COLUMN RNF to rnf;

SELECT *
FROM maintenance_staging;

-- Create table with clean data
CREATE TABLE maintenance_clean AS
SELECT
product_id, product_type, air_temp_k, process_temp_k, rot_speed_rpm, torque_nm, tool_wear, machine_failure,
CASE
	WHEN twf = 1 THEN 'Tool Wear Failure'
	WHEN hdf = 1 THEN 'Heat Dissipation Failure'
	WHEN pwf = 1 THEN 'Power Failure'
	WHEN osf = 1 THEN 'Overstrain Failure'
	WHEN rnf = 1 THEN 'Random Failure'
	ELSE 'No Failure'
END AS failure_category
FROM maintenance_staging;

DELETE FROM maintenance_clean
WHERE product_type IS NULL;

SELECT *
FROM maintenance_clean;