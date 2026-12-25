# SQL Data Warehouse Project

## Project Overview

This project demonstrates the design and implementation of a *modern data warehouse* using *SQL Server* and the *Medallion Architecture* (Bronze → Silver → Gold).

The objective is to build a scalable and well-structured analytics foundation that transforms raw operational data into clean, reliable, and business-ready datasets for reporting and decision-making.

The warehouse consolidates sales-related data from two source systems (*ERP* and *CRM*), supplied as CSV files, and prepares it for analytical querying.

---

## Architecture

The project follows the *Medallion Architecture*, a widely used pattern in modern data engineering:

| Layer     | Purpose                                                                 |
|-----------|-------------------------------------------------------------------------|
| *Bronze* | Raw data ingestion layer. Data is loaded as-is from source systems.    |
| *Silver* | Cleaned and standardized data. Data quality issues are handled here.   |
| *Gold*   | Business-ready analytical layer with dimension and fact tables.        |

### Architecture Diagram

![Data Warehouse Architecture](docs/Model_Architecture.png)

### Data Flow

![Data Flow](docs/data_flow.png)

### Ingestion Model

![Ingestion Model](docs/ingestion%20model%20new.png)

### Star Schema (Gold Layer)

![Star Schema](docs/star_schema1.png)

---

## Project Structure

```text
sql-data-warehouse-project/
├── datasets/                  # Source CSV files (ERP & CRM data)
├── docs/                      # Documentation and diagrams
│   ├── Model_Architecture.png
│   ├── data_flow.png
│   ├── ingestion model new.png
│   ├── star_schema1.png
│   └── data_catalog.md
├── scripts/
│   ├── bronze/                # Raw data loading scripts
│   ├── silver/                # Data cleaning & transformation
│   ├── gold/                  # Dimensional models (views/tables)
│   └── init_database.sql      # Database and schema setup
├── tests/                     # Data quality checks
├── LICENSE
└── README.md
