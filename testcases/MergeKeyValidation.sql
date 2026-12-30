SELECT customer_id, COUNT(*)
FROM source_db.source_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

--Check NULL merge keys:
SELECT *
FROM source_db.source_customers
WHERE customer_id IS NULL;

--Check duplicate current business keys in the target:

SELECT customer_id, COUNT(*)
FROM target_db.dim_customer
WHERE is_current = TRUE
GROUP BY customer_id
HAVING COUNT(*) > 1;
