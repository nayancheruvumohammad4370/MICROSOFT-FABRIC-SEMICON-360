# SEMICON 360 – Semiconductor Supply Chain Intelligence Platform

### End-to-End Data Engineering Project | Microsoft Fabric | SQL Server | PySpark | Delta Lake

## 1. Project Overview

**SEMICON 360** is an end-to-end semiconductor supply chain data engineering platform built using Microsoft Fabric.

The project integrates data across the complete supply chain lifecycle, covering suppliers, procurement, inventory, production, quality inspection, shipments, and customer orders.

The objective is to transform raw operational data into trusted, business-ready analytical datasets using a scalable Medallion Architecture.

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Fabric Data Factory | Data ingestion and orchestration |
| Microsoft Fabric Lakehouse | Centralized data storage |
| SQL Server | Source database and SQL operations |
| PySpark | Data transformation and processing |
| Delta Lake | Reliable data storage and management |
| Medallion Architecture | Bronze, Silver and Gold processing |
| Git & GitHub | Version control and project publishing |

## 3. Architecture

```text
             SQL Server
                 |
                 v
       Fabric Data Factory
                 |
                 v
           BRONZE LAYER
       Raw Data Ingestion
                 |
                 v
           SILVER LAYER
     Cleansing & Transformation
                 |
                 v
            GOLD LAYER
      Business-Ready Datasets
                 |
                 v
       Business Intelligence
          & Reporting
```

## 4. Project Implementation

### Bronze Layer – Data Ingestion

- Metadata-driven ingestion framework
- Integration of 16 source business tables
- Full and incremental data loading
- Watermark-based incremental processing
- Fabric Data Factory pipeline orchestration

### Silver Layer – Data Transformation

- PySpark-based data cleansing
- Null value and duplicate handling
- Data quality validation
- Slowly Changing Dimensions (SCD Type 1 and Type 2)
- Delta Lake MERGE operations
- Delta Time Travel
- Change Data Feed (CDF)
- Quarantine handling for invalid records

### Gold Layer – Business Analytics

Created 8 business analytical tables covering:

- Inventory performance
- Supplier performance
- Procurement performance
- Production performance
- Quality performance
- Shipment performance
- Customer orders
- Supplier invoices

## 5. Validation Results

| Layer | Tables | Validation |
|---|---:|---|
| Silver | 16 | Passed |
| Gold | 8 | Passed |
| **Total** | **24** | **Passed** |
| Failed | 0 | — |

All 24 Silver and Gold analytical tables passed the project's validation checks.

## 6. Premium Business Reports

The project includes a consolidated PDF containing premium business reports developed from the analytical datasets.

**[View SEMICON 360 – Premium Business Reports (PDF)](documentation/SEMICON360_Premium_Business_Reports.pdf)**

## 7. Generative AI-Assisted Development

Generative AI was used as a development accelerator for:

- SQL scripting assistance
- Realistic synthetic data generation
- PySpark transformation development
- Troubleshooting and debugging support
- Data validation and quality-check assistance

All AI-assisted outputs were reviewed, executed, and validated before being incorporated into the project.

## 8. Repository Structure

```text
SEMICON-360/
│
├── architecture/
├── documentation/
│   └── SEMICON360_Premium_Business_Reports.pdf
├── notebooks/
├── pipelines/
├── screenshots/
├── sql/
│
├── .gitignore
├── LICENSE
└── README.md
```

## 9. Project Disclaimer

This project uses synthetic data for educational and portfolio demonstration purposes. It does not contain actual semiconductor company transactions or confidential business information.

## 10. Author

**N. Mohammad Lala Khan**

Data Engineering | SQL | Microsoft Fabric | PySpark | Azure Data Engineering

---

**Engineering Data. Enabling Decisions.**