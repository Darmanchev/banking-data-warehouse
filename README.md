# Banking Data Warehouse

This project is a small banking data warehouse built only with PostgreSQL and SQL scripts. I made it to understand the full path from raw files to an analytical model instead of loading an already cleaned dataset into a dashboard.

## Pipeline

```text
.asc source files -> raw tables -> staging tables -> star schema -> business query
```

The scripts are intentionally split by stage:

1. `01_create_tables.sql` creates text-based raw tables.
2. `02_insert_raw_data.sql` loads the source files with PostgreSQL `COPY`.
3. `03_transformation_stg.sql` converts important fields to numeric types.
4. `04_star_schema.sql` creates date, client, account and district dimensions plus transaction, loan, card and order facts.
5. `05_business_analysis.sql` segments clients using loans, spending and average balance.

## Why PostgreSQL and a star schema

I chose PostgreSQL because `COPY`, date functions, type casting and SQL transformations were enough for the complete exercise. Docker removes the need to install and configure a database manually. A star schema keeps reporting queries understandable and separates descriptive attributes from measurable events.

The hardest part was that the source format is not analysis-ready. Dates are encoded as `YYMMDD`, numeric values arrive as text, some values use `?` for missing data, and the birth-number format also contains gender information. I kept raw tables unchanged first, then performed conversions in staging and dimension scripts so errors were easier to find.

## Run the project

Requirements: Docker with Compose.

```bash
git clone https://github.com/Darmanchev/banking-data-warehouse.git
cd banking-data-warehouse
docker compose up -d
```

After PostgreSQL is ready, execute the scripts in order:

```bash
docker compose exec -T db psql -U admin -d my_warehouse < sql/01_create_tables.sql
docker compose exec -T db psql -U admin -d my_warehouse < sql/02_insert_raw_data.sql
docker compose exec -T db psql -U admin -d my_warehouse < sql/03_transformation_stg.sql
docker compose exec -T db psql -U admin -d my_warehouse < sql/04_star_schema.sql
docker compose exec -T db psql -U admin -d my_warehouse < sql/05_business_analysis.sql
```

Open an interactive SQL shell with:

```bash
docker compose exec db psql -U admin -d my_warehouse
```

Stop the database with `docker compose down`.

## Current status and next steps

The repository demonstrates the complete raw-to-reporting flow, but it is still a course-project pipeline. The scripts are not idempotent, most warehouse foreign keys and quality checks are missing, and orchestration is manual. My next steps would be repeatable rebuild scripts, row-count and null checks, indexes, explicit constraints, incremental loads and a small BI dashboard on top of the fact tables.
