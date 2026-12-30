CREATE TABLE dim_customer (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    customer_name VARCHAR(100),
    email VARCHAR(150),
    city VARCHAR(100),
    status VARCHAR(20),
    effective_start_date DATE,
    effective_end_date DATE,
    is_current BOOLEAN,
    created_at DATETIME
);
