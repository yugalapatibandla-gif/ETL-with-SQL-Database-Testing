-- SCD Type 1 validation

SELECT customer_id, city
FROM target_db.dim_customer
WHERE customer_id = 101
  AND is_current = TRUE;

--SCD Type 2 validation

SELECT *
FROM target_db.dim_customer
WHERE customer_id = 101
ORDER BY effective_start_date;

-- Validate only one current record:
SELECT customer_id, COUNT(*)
FROM target_db.dim_customer
WHERE is_current = TRUE
GROUP BY customer_id
HAVING COUNT(*) > 1;

--Validate date ranges:

SELECT *
FROM target_db.dim_customer
WHERE effective_start_date > effective_end_date;
