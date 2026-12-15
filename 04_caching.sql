-- Snowflake Performance Tuning
-- Step 4: Caching Experiments

USE DATABASE PERFORMANCE_DB;
USE SCHEMA PUBLIC;
USE WAREHOUSE PERFORMANCE_WH;


-- 1. Warehouse Cache

-- Disable persisted result caching
ALTER SESSION SET USE_CACHED_RESULT = FALSE;

-- Suspend warehouse to clear its local cache
ALTER WAREHOUSE PERFORMANCE_WH SUSPEND;

-- First execution: Cold warehouse cache
SELECT ORDER_ID, CUSTOMER_ID, AMOUNT
FROM SALES;

-- Second execution: Potential warehouse cache reuse
SELECT ORDER_ID, CUSTOMER_ID, AMOUNT
FROM SALES;


-- 2. Persisted Query Result Cache

-- Enable result caching
ALTER SESSION SET USE_CACHED_RESULT = TRUE;

-- Verify session parameter
SHOW PARAMETERS LIKE 'USE_CACHED_RESULT' IN SESSION;

-- First execution
SELECT REGION, SUM(AMOUNT) AS TOTAL_REVENUE
FROM SALES
GROUP BY REGION;

-- Suspend warehouse
ALTER WAREHOUSE PERFORMANCE_WH SUSPEND;

-- Repeat query to demonstrate result cache reuse
SELECT REGION, SUM(AMOUNT) AS TOTAL_REVENUE
FROM SALES
GROUP BY REGION;

-- Verify warehouse status
SHOW WAREHOUSES LIKE 'PERFORMANCE_WH';