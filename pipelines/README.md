# Fabric Data Pipelines

This folder contains the exported Microsoft Fabric Data Factory pipeline artifacts for the SEMICON 360 project.

## Pipeline: PL_SEMICON360_METADATA_DRIVEN_INGESTION

**Purpose:** Automate metadata-driven ingestion of semiconductor supply chain data from SQL Server into the Bronze layer of the Fabric Lakehouse.

### Pipeline Activities

1. **Lookup – LK_GET_INGESTION_CONFIG**
   - Retrieves active table configurations from the ingestion metadata table.

2. **ForEach – FE_PROCESS_INGESTION_CONFIG**
   - Iterates through the configured source tables.

3. **Copy – CP_DYNAMIC_TABLE_TO_BRONZE**
   - Dynamically copies source data from SQL Server into the Bronze layer.
   - Supports configuration-driven full and incremental loading.

4. **Stored Procedure – SP_UPDATE_WATERMARK**
   - Executes `dbo.usp_UpdateWatermarkDynamic` after a successful copy.
   - Updates the watermark for the processed table.

### Pipeline Flow

SQL Server
    |
    v
Lookup Ingestion Configuration
    |
    v
ForEach Configured Table
    |
    v
Dynamic Copy to Bronze
    |
    v
Update Watermark

### Pipeline Parameters

- `CN_SEMICON360_SQLSERVER` – SQL Server connection reference.
- `LH_SEMICON360` – Lakehouse reference.

### Export Files

- Pipeline JSON – exported pipeline definition.
- manifest.json – pipeline metadata and visual representation.

**Security:** Credentials and secrets must be stored securely and must never be committed to GitHub.
