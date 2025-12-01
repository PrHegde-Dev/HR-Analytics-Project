# HR Analytics Project

## Description
This project analyzes employee attrition using a dataset of 500 employees. It demonstrates SQL skills (MySQL), data cleaning, EDA, and visualization using Power BI.

## Folder Structure
- `data/` : CSV data file (`hr_employees.csv`)
- `sql/` :
  - `create_table.sql` : create database and table
  - `load_data.sql` : load CSV safely and clean dates
  - `eda_queries.sql` : key exploratory analysis queries
- `powerbi/` : Power BI report PBIX & exported PDF
- `docs/` : README and other documentation

## Steps to Reproduce
1. Run `create_table.sql` to create database and table.
2. Run `load_data.sql` to import CSV and clean data.
3. Run `eda_queries.sql` to perform analysis.
4. Connect Power BI to the `hr_analytics` database and create the dashboard.