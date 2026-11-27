# Bronze Layer - SEMICON 360

## 1. Overview

The Bronze layer is the initial storage layer of the SEMICON 360 Lakehouse. It stores data ingested from the SQL Server source system through Microsoft Fabric Data Factory.

## 2. Source Database

SQL Server database: SEMICON360_DB

## 3. Source Tables

The Bronze layer contains 16 business tables:

| Table | Records |
|---|---:|
| Inventory | 20,000 |
| Materials | 2,000 |
| Products | 500 |
| Suppliers | 500 |
| Customers | 5,000 |
| Warehouses | 10 |
| PurchaseOrders | 50,000 |
| PurchaseOrderDetails | 100,000 |
| GoodsReceipts | 100,000 |
| ProductionOrders | 30,000 |
| ProductionOutput | 100,000 |
| QualityInspection | 100,000 |
| Shipments | 50,000 |
| SupplierInvoices | 50,000 |
| CustomerOrders | 50,000 |
| OrderDetails | 100,000 |

Total source records: 757,510

## 4. Ingestion Framework

Pipeline: PL_SEMICON360_METADATA_DRIVEN_INGESTION

The ingestion process uses:

- IngestionConfig
- WatermarkTable
- Lookup
- ForEach
- Copy
- Dynamic watermark update stored procedure

## 5. Loading Strategy

The framework supports:

- Full load
- Incremental load
- Watermark-based change detection

The configured ingestion approach used 14 full-load tables and 2 incremental-load tables.

## 6. Validation

All 16 Bronze source tables were ingested and their record counts were checked.

## 7. Outcome

The Bronze layer provides the source data foundation for Silver cleansing and Gold business transformations.
