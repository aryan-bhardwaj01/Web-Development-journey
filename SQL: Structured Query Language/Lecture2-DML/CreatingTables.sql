CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY ,
    category_name VARCHAR(50) NOT NULL UNIQUE ,
    description TEXT 
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY ,
    category_id INT NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(50) NOT NULL ,
    price NUMERIC(10 , 3) NOT NULL CHECK (price > 100),
    stock_quantity INT NOT NULL DEFAULT 0 check (stock_quantity >= 0 ),
    is_active BOOLEAN NOT NULL DEFAULT TRUE ,
    created_at DATE  NOT NULL  DEFAULT CURRENT_TIMESTAMP 
);

-- People Purchase 

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY ,
    first_name VARCHAR(50) NOT NULL ,
    last_name VARCHAR(50) NOT NULL ,
    email VARCHAR(100) NOT NULL UNIQUE ,
    phone_number VARCHAR(15),
    customer_city VARCHAR(50),
    customer_country VARCHAR(50) NOT NULL DEFAULT 'INDIA',
    signup_date DATE NOT NULL DEFAULT CURRENT_DATE ,
    loyalty_points INT NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0) ,
    referred_by INT REFERENCES customers(customer_id)
);


-- For Orders one row per customer Order 

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY ,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date DATE NOT NULL  DEFAULT CURRENT_DATE ,
    status  VARCHAR(20) NOT NULL DEFAULT 'pending' 
              CHECK (status IN('pending' ,'processing' , 'completed' ,'cancelled' , 'refunded')),
    shipping_city VARCHAR(50),
    notes TEXT 

);


--  HANDLING ORDER ITEMS 

CREATE TABLE  order_items (
    order_items_id SERIAL PRIMARY KEY ,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE ,
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_place NUMERIC(10,3) NOT NULL CHECK (unit_place > 0)
);

-- HANDLING PAYMENTS 

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY ,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE ,
    payment_date DATE NOT NULL ,
    amount NUMERIC(10,3) NOT NULL CHECK (amount > 0),
    payment_method VARCHAR(20) NOT NULL 
                    CHECK (payment_method IN ('credit_card' , 'debit_card' ,'upi' ,'paypal','bank_transfer' ,'gift_card')),
    status  VARCHAR(20) NOT NULL DEFAULT 'success' 
                    CHECK(status IN ('success' ,'failed' ,'refunded'))
);

SELECT 'employees'   AS table_name, COUNT(*) AS row_count FROM employees
UNION ALL SELECT 'categories',   COUNT(*) FROM categories
UNION ALL SELECT 'products',     COUNT(*) FROM products
UNION ALL SELECT 'customers',    COUNT(*) FROM customers
UNION ALL SELECT 'orders',       COUNT(*) FROM orders
UNION ALL SELECT 'order_items',  COUNT(*) FROM order_items
UNION ALL SELECT 'payments',     COUNT(*) FROM payments;