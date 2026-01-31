WITH customers AS (
    SELECT * FROM {{ ref('stg_customers') }}
),

transactions AS (
    SELECT * FROM {{ ref('stg_transactions') }}
)

SELECT 
    t.transaction_id,
    t.customer_hash_id,
    t.amount,
    t.transaction_date,
    c.country
FROM transactions t
LEFT JOIN customers c ON t.customer_hash_id = c.customer_hash_id