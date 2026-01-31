WITH raw_transactions AS (
    SELECT * FROM {{ source('securepay_raw', 'transactions') }}
)

SELECT
    transaction_id,
    -- Aplicamos el mismo hashing para poder hacer el JOIN después
    SHA2(customer_id, 256) AS customer_hash_id,
    amount,
    transaction_date
FROM raw_transactions