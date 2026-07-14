# 🏦 Banking Data Warehouse

![SQL](https://img.shields.io/badge/SQL-025E8C?style=for-the-badge&logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/docker-%230db7ed.svg?style=for-the-badge&logo=docker&logoColor=white)
![Data Engineering](https://img.shields.io/badge/Data%20Engineering-FF9900?style=for-the-badge)

A project focused on creating an analytical Data Warehouse for the banking sector, built upon ETL process concepts and multidimensional modeling.

## 💡 About the Project

The goal of this project is to develop a fully functional data warehouse that ingests "raw" banking transactions, client records, account details, and loan data. This data is then cleansed, transformed, and structured into a Star Schema, enabling convenient and fast business analysis.

## 🚀 Development Stages (ETL Process)

The project is broken down into logical SQL scripts that replicate a classic data processing pipeline:

1. **`01_create_tables.sql`** — Creating the table structures to receive raw data.
2. **`02_insert_raw_data.sql`** — Loading initial data (`.asc` files from the `data/` folder) into the database.
3. **`03_transformation_stg.sql`** — Data cleansing, filtering, and transformation (Staging layer).
4. **`04_star_schema.sql`** — Building the analytical warehouse using a "Star Schema" (creating Fact and Dimension tables).
5. **`05_business_analysis.sql`** — A set of SQL queries to extract business metrics (e.g., loan analysis, client transaction activity).

## ⚙️ How to Run

The project uses Docker for quick database deployment.

1. Clone the repository:
   ```bash
   git clone https://github.com/Darmanchev/banking-data-warehouse.git
   cd banking-data-warehouse
   ```
2. Spin up the database infrastructure via Docker Compose:
   ```bash
   docker-compose up -d
   ```
3. Execute the SQL scripts from the `sql/` folder in the specified order to deploy the DWH and perform analysis.

---
*This project demonstrates skills in building data warehouse architectures and a deep understanding of SQL.* 📊