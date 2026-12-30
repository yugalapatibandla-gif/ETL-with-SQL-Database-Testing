-- Customer source table
  
CREATE TABLE source_customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(150),
    city VARCHAR(100),
    status VARCHAR(20),
    updated_at DATETIME
);

--Product source table
CREATE TABLE source_products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    updated_at DATETIME
);

--Orders source table

CREATE TABLE source_orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(10,2),
    order_date DATE,
    order_status VARCHAR(30),
    updated_at DATETIME
);
