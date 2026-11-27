# SEMICON 360 | Silver Layer Documentation

**Layer:** Silver - Cleansed and Standardized Data

**Platform:** Microsoft Fabric Lakehouse

**Processing Engine:** PySpark

**Storage Format:** Delta Lake

---

## 1. Layer Overview

The Silver layer transforms raw Bronze datasets into clean, consistent and reliable data using PySpark and Delta Lake.

The objective is to improve data quality, maintain historical changes where required and prepare trusted datasets for business-level Gold transformations.

## 2. Data Transformation and Cleansing

The following transformations were implemented:

| Transformation | Implementation |
|---|---|
| String Standardization | Trimmed leading and trailing spaces. |
| Empty Value Handling | Converted empty strings into NULL values. |
| Duplicate Removal | Removed complete duplicate records. |
| Data Validation | Checked record counts, null values and duplicate records. |
| Data Filtering | Applied filtering and column selection. |
| Data Relationships | Used joins and orphan-record checks. |
| Aggregation Preparation | Applied grouping and aggregation operations where required. |

## 3. Delta Lake Implementation

Silver datasets were stored in Delta format.

Advanced Delta Lake operations practiced:

- MERGE operations for data updates.
- Delta Time Travel for historical data access.
- Delta History for transaction inspection.
- Change Data Feed (CDF) for change tracking.
- OPTIMIZE evaluation for file-level performance analysis.
- VACUUM DRY RUN for safe retention assessment.

## 4. Slowly Changing Dimensions

Supplier data was used to implement historical change management.

| SCD Type | Implementation |
|---|---|
| SCD Type 1 | Updated an existing supplier attribute without preserving the previous value. |
| SCD Type 2 | Preserved the previous supplier version and created a new current version. |

### SCD Type 2 Validation

| Metric | Validated Records |
|---|---:|
| Total Supplier Records | 501 |
| Current Supplier Records | 500 |
| Historical Supplier Records | 1 |
| Validation Status | PASSED |

The historical record was retained using `StartDate`, `EndDate` and `IsCurrent` columns.

## 5. Data Quality and Quarantine

Data quality checks were implemented to identify invalid records before downstream processing.

The quarantine process was tested using deliberately introduced invalid test records.

- Invalid records were isolated in the quarantine location.
- Quarantined records were stored under `Files/quarantine/Inventory`.
- The valid Silver dataset remained unchanged during the quarantine test.

## 6. Incremental Processing and Change Validation

Incremental processing concepts were practiced using Delta Lake operations.

Validation included:

- Processing an incremental test event.
- Checking for duplicate replay.
- Reviewing Delta transaction history.
- Inspecting change data using Change Data Feed.

The incremental event was a controlled simulation, not a new Bronze ingestion.

## 7. Performance Analysis

Spark execution plans and Delta Lake performance concepts were evaluated.

| Concept | Purpose |
|---|---|
| Adaptive Query Execution | Optimizes query execution at runtime. |
| Predicate Pushdown | Reduces unnecessary data scanning. |
| Column Pruning | Reads only the required columns. |
| Repartition | Changes the number of Spark partitions. |
| Coalesce | Reduces the number of partitions. |
| Explain Plan | Inspects the query execution strategy. |

Performance testing was used to understand execution behavior and avoid unnecessary partitioning or compaction.

## 8. Silver Layer Validation

All 16 Silver datasets were validated against their expected record counts.

| Validation Metric | Result |
|---|---:|
| Silver Tables | 16 |
| Passed Tables | 16 |
| Failed Tables | 0 |
| Supplier Historical Records | 1 |

The Supplier table contains 501 records because the additional historical SCD Type 2 version is intentionally preserved.

## 9. Outcome

The Silver layer provides cleansed, standardized and validated Delta datasets for Gold-layer business aggregations.

---

**Project:** SEMICON 360 - Semiconductor Supply Chain Intelligence Platform

**Technologies:** Microsoft Fabric | PySpark | Delta Lake | SQL

**Architecture:** Medallion Architecture
