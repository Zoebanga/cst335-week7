-- ============================================
-- Query 1: Load All Partitions
-- Demonstrates wildcard reading across year/month partitions
-- Shows lakehouse-style unified table abstraction
-- ============================================

SELECT *
FROM read_csv_auto(
    'lakehouse/engagement/year=2024/month=*/engagement_*.csv',
    union_by_name = true
);



-- ============================================
-- Query 2: Partition-Aware Aggregation
-- Demonstrates OLAP aggregation across time partitions
-- ============================================

SELECT 
    month,
    SUM(duration_minutes) AS total_minutes
FROM read_csv_auto(
    'lakehouse/engagement/year=2024/month=*/engagement_*.csv',
    union_by_name = true
)
GROUP BY month
ORDER BY month;



-- ============================================
-- Query 3: Event Type Analysis
-- Demonstrates grouping + analytical workload
-- ============================================

SELECT 
    event_type,
    COUNT(*) AS total_events
FROM read_csv_auto(
    'lakehouse/engagement/year=2024/month=*/engagement_*.csv',
    union_by_name = true
)
GROUP BY event_type
ORDER BY total_events DESC;



-- ============================================
-- Query 4: Schema Evolution Validation
-- Demonstrates forward-compatible schema handling
-- ============================================

SELECT 
    month,
    COUNT(delivery_mode) AS delivery_mode_count
FROM read_csv_auto(
    'lakehouse/engagement/year=2024/month=*/engagement_*.csv',
    union_by_name = true
)
GROUP BY month
ORDER BY month;



-- ============================================
-- Query 5: Governance Summary
-- Demonstrates metadata awareness and schema transition analysis
-- ============================================

SELECT 
    COUNT(*) AS total_events,
    COUNT(delivery_mode) AS events_with_delivery_mode,
    COUNT(*) - COUNT(delivery_mode) AS events_without_delivery_mode
FROM read_csv_auto(
    'lakehouse/engagement/year=2024/month=*/engagement_*.csv',
    union_by_name = true
);-- ============================================
-- Query 6: Explicit Partition Pruning Example
-- Demonstrates reading only a single partition
-- ============================================

SELECT 
    SUM(duration_minutes) AS september_minutes
FROM read_csv_auto(
    'lakehouse/engagement/year=2024/month=09/engagement_sep.csv'
);