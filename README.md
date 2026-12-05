# SQL Data Warehouse Project

## Overview

This project demonstrates the development of a SQL Server-based Data Warehouse using data from two source systems: **CRM (Customer Relationship Management)** and **ERP (Enterprise Resource Planning)**.

The project follows a Medallion Architecture consisting of three layers: Bronze, Silver, and Gold.

The objective is to extract, load, clean, transform, and integrate raw data into structured analytical tables.

## Project Architecture

The project follows a three-layer architecture:

### 1. Bronze Layer
- Stores raw data from CRM and ERP source systems.
- Loads data from CSV files using BULK INSERT.
- Maintains the original structure of source data.
- Uses stored procedures to manage data loading.

### 2. Silver Layer
- Cleans and transforms raw data.
- Handles missing values and duplicates.
- Standardizes data formats and values.
- Integrates CRM and ERP data.

### 3. Gold Layer
- Contains business-ready analytical data.
- Uses fact and dimension tables.
- Follows a Star Schema approach.
- Provides structured data for reporting and analysis.

## Technologies Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL
- BULK INSERT
- Stored Procedures
- Data Cleaning and Transformation
- Medallion Architecture
- Star Schema

## Data Sources

The project uses CSV datasets from two source systems.

**CRM Source:**
- cust_info.csv
- prd_info.csv
- sales_details.csv

**ERP Source:**
- cust_az12.csv
- loc_a101.csv
- px_cat_g1v2.csv

Place the source files in the appropriate dataset folders before executing the loading scripts.

## Project Structure

```text
Sql-Data-Warehouse-Project/
│
├── datasets/
│   ├── source_crm/
│   └── source_erp/
│
├── scripts/
│   ├── bronze/
│   ├── silver/
│   └── gold/
│
├── docs/
│   └── architecture/
│
├── images/
│
├── README.md
└── LICENSE
```

## Data Warehouse Workflow

1. Initialize the Data Warehouse database.
2. Create Bronze, Silver, and Gold schemas.
3. Create tables in the Bronze layer.
4. Load raw CRM and ERP data.
5. Clean and transform data in the Silver layer.
6. Create fact and dimension tables in the Gold layer.
7. Prepare analytical data for reporting.

## How to Run the Project

1. Install Microsoft SQL Server and SQL Server Management Studio.
2. Clone this repository.
3. Download or obtain the required CRM and ERP CSV datasets.
4. Update the BULK INSERT file paths in the SQL scripts to match your local dataset location.
5. Execute the project initialization script.
6. Execute the Bronze layer table creation and loading scripts.
7. Execute the Silver layer table creation, cleaning, and transformation scripts.
8. Execute the Gold layer scripts to create analytical fact and dimension tables.

**Note:** Execute scripts in the correct dependency order. Review database and file paths before running them.

## Key Learning Outcomes

- Understanding Data Warehouse architecture.
- Working with CRM and ERP source data.
- Implementing ETL processes using SQL Server.
- Writing stored procedures for data loading.
- Performing data cleaning and transformation.
- Designing fact and dimension tables.
- Understanding Medallion Architecture and Star Schema.

## Author

Shreya Ganesh Gavali

GitHub: https://github.com/Shreya-918
