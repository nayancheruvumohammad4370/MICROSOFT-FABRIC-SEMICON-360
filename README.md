# SEMICON 360 - Semiconductor Supply Chain Intelligence Platform

## End-to-End Data Engineering Project using Microsoft Fabric

### Project Overview

SEMICON 360 is an end-to-end semiconductor supply chain data engineering project built using Microsoft Fabric, SQL Server, PySpark and Delta Lake.

The platform integrates data across suppliers, procurement, inventory, production, quality inspection, shipments and customer orders.

### Technology Stack

- Microsoft Fabric Data Factory
- Microsoft Fabric Lakehouse
- SQL Server
- PySpark
- Delta Lake
- Medallion Architecture
- Git and GitHub

### Architecture

SQL Server -> Fabric Data Factory -> Bronze -> Silver -> Gold

### Project Implementation

**Bronze Layer**
- Metadata-driven ingestion
- 16 source business tables
- Full and incremental loading
- Watermark-based processing

**Silver Layer**
- PySpark data cleansing
- Null and duplicate handling
- Data quality validation
- SCD Type 1 and Type 2
- Delta Lake MERGE and Time Travel
- Change Data Feed and quarantine

**Gold Layer**
- 8 business analytical tables
- Inventory and supplier performance
- Procurement and production performance
- Quality and shipment performance
- Customer orders and supplier invoices

### Validation Results

| Layer | Tables | Result |
|---|---:|---|
| Silver | 16 | Passed |
| Gold | 8 | Passed |
| Total | 24 | Passed |
| Failed | 0 | 0 |

### Generative AI-Assisted Development

Generative AI supported SQL scripting, synthetic data generation, PySpark transformation development and troubleshooting. All generated logic was reviewed and validated through execution and data-quality checks.

### Project Disclaimer

This project uses synthetic data for educational and portfolio demonstration purposes. It does not contain actual semiconductor company transactions.

### Author

**N. Mohammad Lala Khan**

Data Engineering | SQL | Microsoft Fabric | PySpark | Azure Data Engineering
