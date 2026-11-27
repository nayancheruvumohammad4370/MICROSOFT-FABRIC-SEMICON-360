# SEMICON 360 - Project Architecture

## 1. Architecture Overview

SEMICON 360 follows the Medallion Architecture using Microsoft Fabric.

The data engineering workflow:

SQL Server -> Fabric Data Factory -> Bronze Lakehouse -> Silver Lakehouse -> Gold Lakehouse

## 2. Source System

SQL Server database: SEMICON360_DB

The source contains 16 business tables covering:

- Inventory and materials
- Products and suppliers
- Customers and warehouses
- Purchase orders and goods receipts
- Production and quality inspection
- Shipments and supplier invoices
- Customer orders and order details

## 3. Ingestion Layer - Fabric Data Factory

Pipeline: PL_SEMICON360_METADATA_DRIVEN_INGESTION

Implementation:

- IngestionConfig control table
- WatermarkTable
- Dynamic stored procedure for watermark updates
- Lookup activity
- ForEach activity
- Copy activity
- Stored Procedure activity

The framework supports full and incremental loading based on configuration.

## 4. Bronze Layer

Stores ingested source data in the Lakehouse for downstream processing.

## 5. Silver Layer

PySpark transformations perform:

- Data cleansing and standardization
- Null and duplicate handling
- Data quality checks
- SCD Type 1 and Type 2
- Delta Lake MERGE
- Change Data Feed
- Time Travel
- Invalid-record quarantine

## 6. Gold Layer

Eight business-oriented analytical tables provide data for:

- Inventory analysis
- Supplier performance
- Procurement performance
- Production performance
- Quality inspection
- Shipment performance
- Customer order analysis
- Supplier invoice analysis

## 7. Validation

Final validation covered 16 Silver tables and 8 Gold tables.

Total validated: 24 tables

Failed validations: 0

## 8. Technologies

SQL Server | Microsoft Fabric | Data Factory | Lakehouse | PySpark | Delta Lake
