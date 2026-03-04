SELECT
    c.client_id,
    d.district_name,
    COUNT(DISTINCT fl.loan_id) as total_loans,
    SUM(ft.amount) as total_spent,
    AVG(ft.balance) as avg_account_balance,
    CASE
        WHEN AVG(ft.balance) > 40000 AND COUNT(fl.loan_id) > 0 THEN 'Gold Client'
        WHEN AVG(ft.balance) BETWEEN 10000 AND 40000 THEN 'Silver Client'
        ELSE 'Standard/Risk'
        END as client_segment
FROM dim_client c
         JOIN fact_transaction ft ON c.client_key = ft.client_key
         JOIN dim_district d ON ft.district_key = d.district_key
         LEFT JOIN fact_loan fl ON c.client_key = fl.client_key
GROUP BY c.client_id, d.district_name
ORDER BY avg_account_balance DESC;
