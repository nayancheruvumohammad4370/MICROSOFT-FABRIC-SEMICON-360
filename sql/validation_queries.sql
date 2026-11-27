
USE SEMICON360_DB;
GO

/* 1. Verify all user tables and record counts */
SELECT
    s.name AS SchemaName,
    t.name AS TableName,
    SUM(p.rows) AS TotalRecords
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
JOIN sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY s.name, t.name
ORDER BY s.name, t.name;
GO

/* 2. Verify business table count */
SELECT COUNT(*) AS BusinessTableCount
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
WHERE s.name <> 'dbo';
GO

/* 3. Verify ingestion configuration */
SELECT *
FROM dbo.IngestionConfig
ORDER BY SourceSchema, SourceTable;
GO

/* 4. Verify watermark records */
SELECT *
FROM dbo.WatermarkTable
ORDER BY TableName;
GO

/* 5. Verify pipeline audit records */
SELECT *
FROM dbo.PipelineAudit
ORDER BY 1;
GO

/* 6. Verify stored procedures */
SELECT
    SCHEMA_NAME(schema_id) AS SchemaName,
    name AS ProcedureName
FROM sys.procedures
ORDER BY name;
GO
