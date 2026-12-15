# Snowflake Performance Tuning

## Project Overview

A hands-on Snowflake performance tuning project demonstrating
query optimization, micro-partition pruning, caching mechanisms,
and virtual warehouse cost management using one million
synthetic sales records.

## Technologies Used

- Snowflake
- SQL
- Snowflake Virtual Warehouses
- Snowflake Query Profile
- Git and GitHub

## Dataset

| Table | Records |
|-------|--------:|
| SALES | 1,000,000 |
| CUSTOMERS | 100 |
| PRODUCTS | 20 |

All records are synthetically generated using Snowflake's
GENERATOR, RANDOM, and UNIFORM functions.

## Performance Optimization Techniques

### 1. Column Pruning
Compared SELECT * with selective column retrieval to
demonstrate reduced unnecessary data scanning.

### 2. Micro-partition Organization
Created a transient table with quarter-wise data loading
and analyzed clustering using SYSTEM$CLUSTERING_INFORMATION.

### 3. Micro-partition Pruning
Compared date-range queries on the original and
organized sales tables.

### 4. Predicate Optimization
Compared function-based date filtering with
direct date-range filtering.

### 5. Sorting and Deduplication
Examined the overhead of unnecessary DISTINCT
and ORDER BY operations.

### 6. Join Optimization
Compared CROSS JOIN and INNER JOIN to demonstrate
the impact of Cartesian product generation.

### 7. Caching Mechanisms
Explored two Snowflake caching mechanisms:

- Warehouse local data cache
- Persisted query result cache

### 8. Warehouse Cost Optimization

- X-Small virtual warehouse
- Auto-suspend after 60 seconds
- Automatic warehouse resume
- Statement timeout of 120 seconds
- Query acceleration disabled
- Manual warehouse suspension

## Repository Structure

| File | Description |
|------|-------------|
| 01_setup.sql | Database, warehouse and table creation |
| 02_generate_data.sql | Synthetic dataset generation |
| 03_query_optimization.sql | Query optimization experiments |
| 04_caching.sql | Warehouse and result cache experiments |
| 05_warehouse_management.sql | Compute cost management |
| screenshots/ | Snowflake execution screenshots |
| documentation/ | Project presentation |

## Execution Instructions

1. Log in to Snowflake Snowsight.
2. Execute the SQL scripts in numerical order.
3. Run data generation only once on empty tables.
4. Analyze queries using Snowflake Query Profile.
5. Compare execution time, bytes scanned, partitions
   scanned and cache utilization.
6. Suspend the warehouse after completing experiments.

## Key Learnings

- Snowflake separates storage and compute.
- Micro-partition organization influences data pruning.
- Query design affects resource consumption.
- Warehouse caching and result caching operate differently.
- Warehouse configuration helps control compute costs.

## Limitations

Performance improvements depend on data distribution,
warehouse configuration and cache state.

The experiments demonstrate optimization concepts without
claiming unverified performance improvement percentages.


Chaganti Chinmayi Anand
