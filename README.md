# manufacturing-failure-analysis
## Overview
This project simulates a manufacturing analytics workflow using machine sensor data to evaluate failure risk factors and operational performance.

The objective was to:
- Build a layered SQL data pipeline
- Engineer risk features
- Create aggregated KPI tables
- Develop dashboards in PowerBI

## Schema Setup / Data Cleaning
- Created temperature delta
- Consolidated failure types into a single failure category
- Standardized machine type column
- Removed unecessary raw flags and NULL rows

## Feature Engineering
Engineered predictive risk features:
- `high_torque_flage` (above average torque)
- `high_wear_flag` (above average tool wear)
- `high_temp_flag` (above average process temperature)
- `rpm_band` (Low/Mid/High)

## Aggregated Mart Tables
Created KPI tables for analysis:
- `mart_failure_by_machine_type`
- `mart_failure_by_rpm_band`
- `mart_feature_risk`
- `mart_failure_by_risk_score`
- `mart_overall_summary`

## Power BI Dashboard
Built an executive dashboard including:
- Failure rate by machine type
- Failure rate by RPM band
- Risk score distribution
- Overall system health metrics

## Tools used
- MySQL
- PowerBI
- SQL (CTEs, aggregation, feature engineering)
- Git and GitHub

## Business Impact
This project demonstrates how operational sensor data can be transformed into actionable insights for:
- Maintenance prioritization
- Risk-based intervention
- Operational efficiency monitoring
