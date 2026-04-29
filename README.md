# Azure End-to-End Data Pipeline Project

## Overview
A production-style data pipeline built on Microsoft Azure, demonstrating enterprise data engineering patterns including ingestion, storage, transformation, and warehousing.

## Architecture

HTTP Source (Titanic CSV)
↓
Azure Data Factory (ADF)
↓
Azure Data Lake Storage Gen2 (ADLS)
↓
Databricks (PySpark Transformations)
↓
Snowflake (Data Warehouse / SQL Analytics)


## Technologies Used
| Tool | Purpose |
|------|---------|
| Azure Data Factory | Pipeline orchestration & ingestion |
| Azure Data Lake Storage Gen2 | Raw data storage |
| Databricks (PySpark) | Data transformation & processing |
| Snowflake | Cloud data warehouse & analytics |

## Pipeline Steps
1. **Ingest** — ADF pulls CSV data via HTTP and lands it in ADLS Gen2 `raw-data` container
2. **Store** — Data sits in Data Lake with hierarchical namespace enabled
3. **Transform** — Databricks PySpark notebook loads and transforms the data
4. **Analyze** — Snowflake SQL queries run aggregations on the final table

## Key Skills Demonstrated
- Azure Data Factory pipeline design
- ADLS Gen2 configuration with hierarchical namespace
- PySpark transformations in Databricks
- Snowflake table creation, data loading, and SQL analytics
