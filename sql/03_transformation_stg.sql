
CREATE TABLE stg_account AS
SELECT
    account_id,
    district_id,
    frequency,
    date
FROM raw_account;

CREATE TABLE stg_client AS
SELECT
    client_id,
    birth_number,
    district_id
FROM raw_client;

CREATE TABLE stg_disp AS
SELECT
    disp_id,
    client_id,
    account_id,
    type
FROM raw_disp;

CREATE TABLE stg_order AS
SELECT
    order_id,
    account_id,
    bank_to,
    account_to,
    amount::NUMERIC,
    k_symbol
FROM raw_order;

CREATE TABLE stg_trans AS
SELECT
    trans_id,
    account_id,
    date,
    type,
    operation,
    amount::NUMERIC,
    balance::NUMERIC,
    k_symbol,
    bank,
    account
FROM raw_trans;

CREATE TABLE stg_loan AS
SELECT
    loan_id,
    account_id,
    date,
    amount::NUMERIC,
    duration,
    payments,
    status
FROM raw_loan;

CREATE TABLE stg_card AS
SELECT
    card_id::INT,
    disp_id::INT,
    type,
    issued
FROM raw_card;

CREATE TABLE stg_district AS
SELECT
    A1 AS district_id,
    A2 AS district_name,
    A3 AS region,
    A4::INT AS population,
    A5 AS municipalities_lt_499,
    A6 AS municipalities_500_1999,
    A7 AS municipalities_2000_9999,
    A8 AS municipalities_gt_10000,
    A9 AS no_of_cities,
    A10 AS urban_ratio,
    A11::NUMERIC AS avg_salary,
    A12 AS unemployment_95,
    A13 AS unemployment_96,
    A14::NUMERIC AS entrepreneurs_per_1000,
    A15 AS crimes_95,
    A16 AS crimes_96
FROM raw_district;

