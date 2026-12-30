SELECT COUNT(*) AS source_count
FROM source_db.source_customers;

SELECT COUNT(*) AS target_count
FROM target_db.dim_customer
WHERE is_current = TRUE;

-- compare records using the business key

SELECT
    s.customer_id,
    s.customer_name AS source_name,
    t.customer_name AS target_name
FROM source_db.source_customers s
LEFT JOIN target_db.dim_customer t
    ON s.customer_id = t.customer_id
   AND t.is_current = TRUE
WHERE t.customer_id IS NULL
   OR s.customer_name <> t.customer_name;
