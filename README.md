# Azure Synapse Analytics – SQL Scripts

A collection of hands-on SQL scripts created while learning and practicing **Azure Synapse Analytics**, covering data ingestion, external tables, data distribution, and querying data stored in Azure Data Lake Storage Gen2.

## Repository Structure

```text
.
└── sqlscripts/
    ├── CETAS.sql
    ├── COPY INTO.sql
    ├── distributed_tables.sql
    ├── Create_Ext_Table.sql
    ├── EXTERNAL_RES.sql
    ├── POLYBASE_CTAS.sql
    ├── Scenario.sql
    ├── Views.sql
    └── openrowset.sql
```

## Synapse SQL Pools Used

Both SQL pool types were used for hands-on practice:

### 1. Dedicated SQL Pool
- Table creation and distribution strategies.
- Round Robin, Replicate, and Hash distribution.
- COPY INTO for loading data.
- PolyBase and CTAS.
- External tables and Parquet data.
- CETAS.

### 2. Serverless SQL Pool
- OPENROWSET for querying files directly from Azure Data Lake Storage.
- External data sources and database-scoped credentials.
- External file formats (CSV and Parquet).
- External tables.
- Creating views over external data.

## Topics Covered

| Script | Concepts |
|---|---|
| `CETAS.sql` | Create External Table As Select (CETAS) |
| `COPY INTO.sql` | Data loading using COPY INTO |
| `distributed_tables.sql` | Round Robin, Replicate and Hash distribution |
| `Create_Ext_Table.sql` | Creating external tables |
| `EXTERNAL_RES.sql` | Managed Identity, external data sources and Parquet format |
| `POLYBASE_CTAS.sql` | PolyBase and CTAS |
| `Scenario.sql` | External tables and querying external data |
| `Views.sql` | Views using OPENROWSET |
| `openrowset.sql` | OPENROWSET, credentials, CSV and Parquet formats |

## Technologies & Services

- Azure Synapse Analytics
- Dedicated SQL Pool
- Serverless SQL Pool
- Azure Data Lake Storage Gen2
- T-SQL
- Managed Identity
- Parquet and CSV

## Purpose

This repository documents practical implementations of Azure Synapse Analytics concepts as part of my Azure Data Engineering learning journey.

**Note:** These scripts are learning exercises. Update storage paths, credentials, database names, and external object definitions according to your Azure environment before execution.
