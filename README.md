# Banking Data Warehouse & Customer Scoring (PKDD'99)

## 📌 Project Overview
This project implements a complete **End-to-End Data Warehouse** solution using PostgreSQL and Docker. 
The goal is to transform raw banking data (Berka Dataset) into a **Star Schema** to analyze customer behavior and credit risks.

## 🏗 Architecture
The data pipeline follows the **Medallion-like architecture**:
1. **Landing Zone (Raw):** Initial data ingestion from `.asc` files.
2. **Staging Area (STG):** Data cleaning, type casting (casting strings to Numeric/Date), and handling missing values.
3. **Core Layer (DWH):** Implementation of a **Kimball Star Schema** with Fact and Dimension tables.

## 🚀 How to Run
1. Clone the repository.
2. Place the source files in the `/data` folder.
3. Run the environment:
   ```bash
   docker-compose up -d