{{ config(materialized='view') }}

WITH raw_customers AS (
    SELECT * FROM {{ source('securepay_raw', 'customers') }}
)

SELECT
    -- 1. PSEUDONIMIZACIÓN (Hashing)
    -- Reemplazamos el ID real por un Hash SHA-256 irreversible
    SHA2(customer_id, 256) AS customer_hash_id,
    
    -- 2. DATOS PARA ANALÍTICA (No sensibles)
    first_name,
    last_name,
    country,
    registration_date,
    
    -- 3. FILTRO ÉTICO (GDPR)
    -- Solo pasamos los registros de usuarios que aceptaron marketing
    consent_marketing
FROM raw_customers
WHERE consent_marketing = TRUE