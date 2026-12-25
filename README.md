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
```
# Key Features
- End-to-end ETL process using T-SQL.
- Implementation of Bronze → Silver → Gold layers.
. Dimensional modeling (Star Schema).
. Creation of dimension tables (e.g. dim_customers, dim_products).
. Creation of fact tables for sales analysis.
. Data quality checks and validation.
. Data catalog documentation for the Gold layer.
. SQL analytics on customer behaviour, product performance, and sales trends.

# Technologies Used
. SQL Server / T-SQL.
. Medallion Architecture.
. ETL Concepts.
. Dimensional Modeling (Star Schema).
. Data Quality Validation.

# Business Value
This project simulates a real-world data engineering workflow by:
1. Ingesting raw data from multiple source systems
2. Cleaning and standardizing the data
3. Integrating data into a consistent structure
4. Modelling it for analytical use
5. Enabling business users to run reliable queries for insights
The Gold layer supports analysis such as:
Customer behaviour
Product performance
Sales trends over time

# How to Run the Project
1. Run scripts/init_database.sql to create the database and required schemas.
2. Load the source CSV files into the Bronze layer.
3. Execute the Silver layer scripts to clean and transform the data.
4. Create the Gold layer views/tables for analytics.
5. Run the quality checks located in the tests folder.
6. Query the Gold layer for business insights.

# Author
# Chi I-Vid Soft Ndeh
Junior Data Analyst | Business Intelligence.
. GitHub: github.com/ividchi.
. LinkedIn: linkedin.com/in/chi-i-vid-soft-ndeh-536065181.
. Project Repository: sql-data-warehouse-project.
# License
This project is licensed under the MIT License.
