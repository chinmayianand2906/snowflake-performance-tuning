-- Snowflake Performance Tuning
-- Step 5: Warehouse Management and Cost Optimization

USE DATABASE PERFORMANCE_DB;
USE SCHEMA PUBLIC;
USE WAREHOUSE PERFORMANCE_WH;

-- Inspect warehouse configuration
SHOW WAREHOUSES LIKE 'PERFORMANCE_WH';

-- Disable Query Acceleration Service
ALTER WAREHOUSE PERFORMANCE_WH
SET ENABLE_QUERY_ACCELERATION = FALSE;

-- Configure compute cost controls
ALTER WAREHOUSE PERFORMANCE_WH SET
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE
    STATEMENT_TIMEOUT_IN_SECONDS = 120;

-- Inspect all warehouses
SHOW WAREHOUSES;

-- Restore default session settings
ALTER SESSION UNSET USE_CACHED_RESULT;
ALTER SESSION UNSET QUERY_TAG;

-- Suspend warehouse to prevent unnecessary compute costs
ALTER WAREHOUSE PERFORMANCE_WH SUSPEND;

-- Verify final warehouse status
SHOW WAREHOUSES LIKE 'PERFORMANCE_WH';