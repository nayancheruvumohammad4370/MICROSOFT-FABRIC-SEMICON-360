# SEMICON 360 | Gold Layer Documentation

**Layer:** Gold - Business-Ready Analytical Data

**Platform:** Microsoft Fabric Lakehouse

**Processing Engine:** PySpark

**Storage Format:** Delta Lake

---

## 1. Layer Overview

The Gold layer is the final layer of the SEMICON 360 Medallion Architecture.

It contains business-oriented analytical datasets created by transforming and aggregating validated Silver data.

The objective is to provide reliable, structured datasets for supply chain performance analysis and downstream reporting.

## 2. Gold Data Model

Eight analytical Delta tables were developed to cover the major business functions of the semiconductor supply chain.

### Gold Analytical Datasets

| No. | Gold Table | Business Area | Records |
|---:|---|---|---:|
| 01 | Gold_Inventory | Inventory Management | 10 |
| 02 | Gold_Supplier_Performance | Supplier Management | 500 |
| 03 | Gold_Procurement_Performance | Procurement | 500 |
| 04 | Gold_Production_Performance | Manufacturing | 1,500 |
| 05 | Gold_Quality_Inspection_Performance | Quality Management | 1,500 |
| 06 | Gold_Shipment_Performance | Logistics | 500 |
| 07 | Gold_Customer_Order_Performance | Customer Orders | 5,000 |
| 08 | Gold_Supplier_Invoice_Performance | Finance | 500 |
| | **TOTAL** | **8 Analytical Tables** | **10,010** |

## 3. Business Metrics and Aggregations

### 3.1 Inventory Performance

**Table:** `Gold_Inventory`

Provides warehouse-level inventory analysis.

Key measures:

- Available quantity
- Reserved quantity
- Total inventory quantity

| Metric | Project Result |
|---|---:|
| Warehouses | 10 |
| Available Quantity | 53,200,025 |
| Reserved Quantity | 2,938,800 |
| Total Inventory Quantity | 56,138,825 |

### 3.2 Supplier Performance

**Table:** `Gold_Supplier_Performance`

Provides supplier-level procurement and goods-receipt performance analysis.

Key measures:

- Purchase order count
- Goods receipt count
- Received quantity

| Metric | Project Result |
|---|---:|
| Suppliers | 500 |
| Purchase Orders | 50,000 |
| Goods Receipts | 100,000 |
| Received Quantity | 7,450,000 |

### 3.3 Procurement Performance

**Table:** `Gold_Procurement_Performance`

Supports supplier-level procurement volume and purchasing value analysis.

Key measures:

- Purchase order count
- Material line count
- Procurement quantity
- Procurement value

| Metric | Project Result |
|---|---:|
| Suppliers | 500 |
| Purchase Orders | 50,000 |
| Material Lines | 100,000 |
| Procurement Quantity | 54,752,500 |
| Procurement Value | 69,131,118,750 |

### 3.4 Production Performance

**Table:** `Gold_Production_Performance`

Provides product-level production analysis grouped by production status.

Key measures:

- Production orders
- Production output
- Produced quantity
- Good quantity
- Rejected quantity

| Metric | Project Result |
|---|---:|
| Product and Status Groups | 1,500 |
| Production Orders | 30,000 |
| Production Output Records | 100,000 |
| Produced Quantity | 74,950,000 |
| Good Quantity | 73,750,000 |
| Rejected Quantity | 1,200,000 |

### 3.5 Quality Inspection Performance

**Table:** `Gold_Quality_Inspection_Performance`

Provides product-level quality inspection analysis grouped by inspection status.

Key measures:

- Inspection count
- Inspected quantity
- Defect quantity
- Inspection status distribution

| Metric | Project Result |
|---|---:|
| Product and Status Groups | 1,500 |
| Inspection Records | 100,000 |
| Inspected Quantity | 74,950,000 |
| Defect Quantity | 950,000 |

**Inspection Status Distribution**

| Status | Records |
|---|---:|
| Passed | 77,143 |
| Review | 12,857 |
| Rework | 10,000 |
| **Total** | **100,000** |

### 3.6 Shipment Performance

**Table:** `Gold_Shipment_Performance`

Supports supplier-level shipment tracking and logistics status analysis.

| Metric | Project Result |
|---|---:|
| Supplier Groups | 500 |
| Total Shipments | 50,000 |
| Processing | 12,500 |
| In Transit | 12,500 |
| Delivered | 12,500 |
| Delayed | 12,500 |

### 3.7 Customer Order Performance

**Table:** `Gold_Customer_Order_Performance`

Provides customer-level order volume and revenue analysis.

Key measures:

- Customer count
- Order count
- Order line count
- Ordered quantity
- Revenue

| Metric | Project Result |
|---|---:|
| Customers | 5,000 |
| Customer Orders | 50,000 |
| Order Details | 100,000 |
| Ordered Quantity | 25,950,000 |
| Revenue | 20,059,687,500 |

### 3.8 Supplier Invoice Performance

**Table:** `Gold_Supplier_Invoice_Performance`

Supports supplier-level invoice and payment analysis.

Key measures:

- Invoice count
- Invoice amount
- Paid amount
- Pending amount
- Overdue amount

| Metric | Project Result |
|---|---:|
| Suppliers | 500 |
| Supplier Invoices | 50,000 |
| Invoice Amount | 1,812,468,750 |
| Paid Amount | 604,152,916.25 |
| Pending Amount | 604,178,750 |
| Overdue Amount | 604,137,083.75 |

## 4. Gold Layer Design Principles

The Gold datasets were developed using the following principles:

- Business-oriented aggregation.
- Consistent metric calculations.
- Reusable Delta Lake tables.
- Clear analytical grouping and reporting grain.
- Separation of data transformation from downstream reporting.

## 5. Performance Analysis

The Gold datasets were evaluated using Spark execution plans and read-performance tests.

The analysis included:

- Adaptive Query Execution.
- Parquet scan behavior.
- Predicate pushdown.
- Column pruning.
- Delta file-size inspection.

No unnecessary partitioning or compaction was introduced where testing did not justify it.

## 6. Final Gold Layer Validation

All eight Gold tables were successfully validated against their expected record counts.

| Validation Metric | Result |
|---|---:|
| Gold Tables | 8 |
| Passed Tables | 8 |
| Failed Tables | 0 |
| Total Gold Records | 10,010 |

## 7. Business Value

The Gold layer transforms operational supply chain data into business-ready analytical datasets.

It enables analysis across:

- Inventory availability and warehouse stock.
- Supplier and procurement performance.
- Manufacturing output and rejection.
- Quality inspection outcomes.
- Shipment status and logistics.
- Customer orders and revenue.
- Supplier invoice and payment status.

---

**Project:** SEMICON 360 - Semiconductor Supply Chain Intelligence Platform

**Technologies:** Microsoft Fabric | PySpark | Delta Lake | SQL

**Architecture:** Medallion Architecture
