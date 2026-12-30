SELECT COUNT(*) AS source_count
FROM source_db.source_customers;

SELECT COUNT(*) AS target_count
FROM target_db.dim_customer
WHERE is_current = TRUE;
