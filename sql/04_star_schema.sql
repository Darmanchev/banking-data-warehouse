CREATE TABLE dim_date AS
SELECT
    CAST(TO_CHAR(d, 'YYMMDD') AS INT) AS date_key,
    d AS full_date,
    EXTRACT(YEAR FROM d)::SMALLINT AS year,
    EXTRACT(MONTH FROM d)::SMALLINT AS month,
    EXTRACT(DAY FROM d)::SMALLINT AS day,
    CASE WHEN EXTRACT(ISODOW FROM d) IN (6,7) THEN TRUE ELSE FALSE END AS is_weekend
FROM generate_series(
             DATE '1993-01-01',
             DATE '1998-12-31',
             '1 day'::INTERVAL
     ) AS d;

ALTER TABLE dim_date ADD PRIMARY KEY (date_key);

CREATE TABLE dim_client AS
SELECT
    client_id::INT,
    CASE
        WHEN SUBSTRING(birth_number, 3, 2)::INT > 12 THEN
            MAKE_DATE(1900 + LEFT(birth_number, 2)::INT,
                      SUBSTRING(birth_number, 3, 2)::INT - 50,
                      RIGHT(birth_number, 2)::INT)
        ELSE
            MAKE_DATE(1900 + LEFT(birth_number, 2)::INT,
                      SUBSTRING(birth_number, 3, 2)::INT,
                      RIGHT(birth_number, 2)::INT)
        END AS birth_date,
    CASE WHEN SUBSTRING(birth_number, 3, 2)::INT > 12 THEN 'F' ELSE 'M' END AS gender
FROM stg_client
WHERE LENGTH(birth_number) = 6 AND birth_number ~ '^[0-9]+$';

ALTER TABLE dim_client ADD COLUMN client_key SERIAL PRIMARY KEY;

CREATE TABLE dim_account AS
SELECT
    account_id::INT,
    MAKE_DATE(1900 + LEFT(date, 2)::INT,
              SUBSTRING(date, 3, 2)::INT,
              RIGHT(date, 2)::INT) AS creation_date
FROM stg_account
WHERE LENGTH(date) = 6;

ALTER TABLE dim_account ADD COLUMN account_key SERIAL PRIMARY KEY;

CREATE TABLE dim_district AS
SELECT
    district_id::INT,
    district_name,
    region,
    NULLIF(TRIM(avg_salary::TEXT), '')::NUMERIC AS avg_salary,
    NULLIF(NULLIF(TRIM(unemployment_96::TEXT), ''), '?')::NUMERIC AS unemployment
FROM stg_district;

ALTER TABLE dim_district ADD COLUMN district_key SERIAL PRIMARY KEY;


CREATE TABLE fact_transaction AS
SELECT
    tr.trans_id::INT AS trans_id,
    a.account_key,
    c.client_key,
    d.district_key,
    t.date_key,
    tr.amount::NUMERIC,
    tr.balance::NUMERIC,
    tr.type AS trans_type,
    tr.operation,
    tr.k_symbol
FROM stg_trans tr
         JOIN stg_account acc_raw ON tr.account_id = acc_raw.account_id
         JOIN dim_account a ON acc_raw.account_id::INT = a.account_id
         JOIN dim_date t ON tr.date::INT = t.date_key
         JOIN stg_disp disp ON tr.account_id = disp.account_id
         JOIN dim_client c ON disp.client_id::INT = c.client_id
         JOIN dim_district d ON acc_raw.district_id::INT = d.district_id
WHERE LENGTH(tr.date) = 6 AND tr.date ~ '^[0-9]+$';

ALTER TABLE fact_transaction ADD COLUMN trans_key SERIAL PRIMARY KEY;

CREATE TABLE fact_loan AS
SELECT
    l.loan_id::INT,
    a.account_key,
    c.client_key,
    d.district_key,
    l.date::INT AS date_key,
    l.amount::NUMERIC,
    l.duration::INT,
    l.payments::NUMERIC,
    CASE l.status
        WHEN 'A' THEN 'Finished, no problems'
        WHEN 'B' THEN 'Finished, not paid'
        WHEN 'C' THEN 'Running, OK'
        WHEN 'D' THEN 'Running, in debt'
        END AS status_desc
FROM stg_loan l
         JOIN stg_account acc_raw ON l.account_id = acc_raw.account_id
         JOIN dim_account a ON acc_raw.account_id::INT = a.account_id
         JOIN dim_date t ON l.date::INT = t.date_key
         JOIN stg_disp disp ON l.account_id = disp.account_id
         JOIN dim_client c ON disp.client_id::INT = c.client_id
         JOIN dim_district d ON acc_raw.district_id::INT = d.district_id
WHERE LENGTH(l.date) = 6 AND disp.type = 'OWNER';

ALTER TABLE fact_loan ADD COLUMN loan_key SERIAL PRIMARY KEY;

CREATE TABLE fact_card AS
SELECT
    c.card_id::INT,
    a.account_key,
    cl.client_key,
    LEFT(TRIM(c.issued::TEXT), 6)::INT AS issued_date_key,
    c.type AS card_type,
    d.disp_id::INT
FROM stg_card c
         JOIN stg_disp d ON c.disp_id::TEXT = d.disp_id::TEXT
         JOIN dim_account a ON d.account_id::INT = a.account_id
         JOIN dim_date t ON LEFT(TRIM(c.issued::TEXT), 6)::INT = t.date_key
         JOIN dim_client cl ON d.client_id::INT = cl.client_id
WHERE LENGTH(TRIM(LEFT(c.issued::TEXT, 6))) = 6;


CREATE TABLE fact_order AS
SELECT
    o.order_id::INT AS order_id,
    a.account_key,
    c.client_key,
    d.district_key,
    o.amount::NUMERIC,
    o.k_symbol AS purpose,
    o.bank_to,
    o.account_to
FROM stg_order o
         JOIN stg_account acc_raw ON o.account_id = acc_raw.account_id
         JOIN dim_account a ON acc_raw.account_id::INT = a.account_id
         JOIN stg_disp disp ON o.account_id = disp.account_id
         JOIN dim_client c ON disp.client_id::INT = c.client_id
         JOIN dim_district d ON acc_raw.district_id::INT = d.district_id
WHERE disp.type = 'OWNER';

ALTER TABLE fact_order ADD COLUMN order_key SERIAL PRIMARY KEY;