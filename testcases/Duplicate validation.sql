-- Source duplicate validation:

SELECT customer_id, COUNT(*)
FROM source_db.source_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

--Target duplicate validation:

SELECT order_id, COUNT(*)
FROM target_db.fact_orders
GROUP BY order_id
HAVING COUNT(*) > 1;
