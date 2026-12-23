
INSERT  INTO  customers 
(first_name, last_name ,email , phone_number , customer_city)
VALUES 
(
    'Ankit',
    'kumar',
    'kumarankit@example',
    '56565656',
    'Jaipur'
)

SELECT * FROM customers ;

-- if want to add more value in just one  queary
INSERT INTO categories (
    category_name ,
    description 
)
VALUES 
( 'Dairy' , 'Dairy Products' ),
( 'Grocery','Grocery Products'),
('Skincare' , 'beauty Care Products');

SELECT * FROM categories


INSERT INTO products (category_id, product_name, price, stock_quantity, is_active, created_at) VALUES
    (4, 'Wireless Mouse',                119.99, 120, TRUE,  '2023-01-10'),
    (4, 'Mechanical Keyboard',           179.99,  45, TRUE,  '2023-01-10'),
    (4, 'USB-C Hub',                     134.50,   0, TRUE,  '2023-02-01'),
    (4, '27-inch Monitor',              249.99,  15, TRUE,  '2023-02-15'),
    (4, 'Noise Cancelling Headphones',  129.00,  30, TRUE,  '2023-03-01'),
    (5, 'Stainless Steel Kettle',        139.99,  60, TRUE,  '2023-01-20'),
    (5, 'Non-stick Frying Pan',          124.99,  80, TRUE,  '2023-01-20'),
    (5, 'Air Fryer',                     189.99,  25, TRUE,  '2023-02-10'),
    (5, 'Coffee Maker',                  154.99,  40, TRUE,  '2023-02-10'),
    (5, 'Blender',                       144.50,  35, TRUE,  '2023-03-05'),
    (6, 'Learning SQL',                  142.00, 100, TRUE,  '2023-01-05'),
    (6, 'Clean Code',                    138.50,  70, TRUE,  '2023-01-05'),
    (6, 'The Pragmatic Programmer',      145.00,  55, TRUE,  '2023-01-05'),
    (6, 'Atomic Habits',                 116.99, 150, TRUE,  '2023-01-05'),
    (6, 'Deep Work',                     118.99,  90, TRUE,  '2023-01-05'),
    (7, 'Men''s Cotton T-Shirt',         114.99, 200, TRUE,  '2023-02-01'),
    (7, 'Women''s Denim Jacket',         159.99,  40, TRUE,  '2023-02-01'),
    (7, 'Running Shoes',                 189.00,  60, TRUE,  '2023-02-20'),
    (7, 'Wool Sweater',                  149.99,  35, TRUE,  '2023-03-10'),
    (7, 'Rain Jacket',                   169.99,  20, FALSE, '2023-02-20'),
    (8, 'Yoga Mat',                      122.00, 110, TRUE,  '2023-01-25'),
    (8, 'Dumbbell Set 20kg',             175.00,  25, TRUE,  '2023-01-25'),
    (8, 'Camping Tent 2-Person',        110.00,  18, TRUE,  '2023-03-15'),
    (8, 'Cycling Helmet',                139.99,  50, TRUE,  '2023-03-15'),
    (8, 'Water Bottle 1L',               112.99, 180, TRUE,  '2023-01-25'),
    (3, 'Moisturizing Cream',            118.50,  95, TRUE,  '2023-02-05'),
    (3, 'Electric Toothbrush',           149.99,  40, TRUE,  '2023-02-05'),
    (3, 'Hair Dryer',                    134.99,  30, TRUE,  '2023-02-05'),
    (3, 'Sunscreen SPF50',               115.99, 100, TRUE,  '2023-03-01'),
    (3, 'Perfume 50ml',                  165.00,  25, TRUE,  '2023-03-01');


INSERT INTO categories (category_name, description) VALUES
    ('Electronics',            'Gadgets, computer accessories and audio equipment'),
    ('Home & Kitchen',         'Appliances and tools for cooking and the home'),
    ('Books',                  'Programming, productivity and self-improvement books'),
    ('Clothing',               'Everyday apparel for men and women'),
    ('Sports & Outdoors',      'Fitness, camping and outdoor gear');


SELECT * FROM products ;

-- UPDATE: Used to modify existing records in a table.
-- SET: Specifies the column and the new value you want to assign.
-- WHERE: Specifies the condition to identify which row(s) should be updated.
-- Without a WHERE clause, all rows in the table will be updated.

UPDATE products
SET stock_quantity = 10 
WHERE product_id = 33 ;

UPDATE products
SET  is_active = FALSE ;

-- IF we increase the price

UPDATE products
SET price = price + 499 ;

-- TRUNC(): Removes the decimal portion without rounding the number.
-- TRUNC(price, 0): Keeps zero digits after the decimal point.

UPDATE products
SET price = TRUNC(price, 0)
WHERE price > 700;

-- delete data

SELECT * FROM departments;

DELETE FROM departments
WHERE department_id = 4 ;




INSERT INTO customers (first_name, last_name, email, phone_number, customer_city, customer_country, signup_date, loyalty_points, referred_by) VALUES
    ('Alice',    'Johnson',  'alice.johnson@email.com',  '212-555-0101', 'New York',      'USA',    '2023-01-15', 320, NULL),
    ('Brian',    'Kim',      'brian.kim@email.com',      NULL,           'Los Angeles',   'USA',    '2023-02-20', 150, 1),
    ('Carla',    'Mendes',   'carla.mendes@email.com',   '305-555-0103', 'Miami',         'USA',    '2023-03-05',  80, NULL),
    ('David',    'Okoro',    'david.okoro@email.com',    '312-555-0104', 'Chicago',       'USA',    '2023-03-22',   0, NULL),
    ('Elena',    'Petrova',  'elena.petrova@email.com',  NULL,           'Seattle',       'USA',    '2023-04-10', 210, 1),
    ('Farid',    'Haidari',  'farid.haidari@email.com',  '206-555-0106', 'Seattle',       'USA',    '2023-04-18',  45, NULL),
    ('Grace',    'Lin',      'grace.lin@email.com',      '415-555-0107', 'San Francisco', 'USA',    '2023-05-02', 500, NULL),
    ('Hassan',   'Ali',      'hassan.ali@email.com',     NULL,           'Houston',       'USA',    '2023-05-29',  60, 3),
    ('Isabella', 'Rossi',    'isabella.rossi@email.com', '617-555-0109', 'Boston',        'USA',    '2023-06-14',   0, NULL),
    ('Jamal',    'Carter',   'jamal.carter@email.com',   '404-555-0110', 'Atlanta',       'USA',    '2023-07-01',  90, NULL),
    ('Kavya',    'Reddy',    'kavya.reddy@email.com',    '512-555-0111', 'Austin',        'USA',    '2023-07-19', 130, 7),
    ('Liam',     'O''Brien', 'liam.obrien@email.com',    NULL,           'Denver',        'USA',    '2023-08-08',  20, NULL),
    ('Mei',      'Tanaka',   'mei.tanaka@email.com',     '602-555-0113', 'Phoenix',       'USA',    '2023-08-27',  75, NULL),
    ('Noah',     'Schmidt',  'noah.schmidt@email.com',   NULL,           NULL,            'USA',    '2023-09-10',   0, NULL),
    ('Olivia',   'Martin',   'olivia.martin@email.com',  '503-555-0115', 'Portland',      'USA',    '2023-09-30', 260, 7),
    ('Paulo',    'Souza',    'paulo.souza@email.com',    NULL,           'Sao Paulo',     'Brazil', '2023-10-12',  15, NULL),
    ('Queenie',  'Wu',       'queenie.wu@email.com',     NULL,           'Toronto',       'Canada', '2023-11-02',  40, NULL),
    ('Ravi',     'Kapoor',   'ravi.kapoor@email.com',    NULL,           'Mumbai',        'India',  '2023-11-25',   0, NULL),
    ('Sofia',    'Nowak',    'sofia.nowak@email.com',    NULL,           NULL,            'Poland', '2023-12-05',   0, NULL),
    ('Tomas',    'Vidal',    'tomas.vidal@email.com',    NULL,           'Madrid',        'Spain',  '2024-01-08',   0, NULL);


SELECT * FROM customers;


INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary, manager_id, hire_date) VALUES
    ('Priya',  'Nair',      'priya.nair@techbazaar.com',      1, 'Sales Representative', 62000.00, 7,    '2020-06-15'),
    ('Fake',   'Robert',    'robert.chen@techbazaar.com',     1, 'Rep',                  50000.00, 7,    '2024-01-01'),
    ('Marcus', 'Webb',      'marcus.webb@techbazaar.com',     1, 'Sales Representative', 58000.00, 7,    '2021-09-01'),
    ('Elena',  'Garcia',    'elena.garcia@techbazaar.com',    1, 'Senior Sales Rep',     68000.00, 7,    '2019-11-20'),
    ('James',  'Okafor',    'james.okafor@techbazaar.com',    2, 'Support Lead',         72000.00, NULL, '2018-05-10'),
    ('Lily',   'Zhang',     'lily.zhang@techbazaar.com',      2, 'Support Agent',        48000.00, 7,    '2022-02-14'),
    ('Diego',  'Fernandez', 'diego.fernandez@techbazaar.com', 2, 'Support Agent',        46000.00, 7,    '2023-01-09'),
    ('Sara',   'Osei',      'sara.osei@techbazaar.com',       3, 'Warehouse Lead',       55000.00, NULL, '2020-08-23');





INSERT INTO orders (customer_id, employee_id, order_date, status, shipping_city) VALUES
    (1,  2,    '2024-01-05', 'completed', 'New York'),
    (3,  NULL, '2024-01-07', 'completed', 'Miami'),
    (5,  25,    '2024-01-10', 'completed', 'Seattle'),
    (7,  NULL, '2024-01-12', 'cancelled', 'San Francisco'),
    (9,  3,    '2024-01-15', 'completed', 'Boston'),
    (2,  2,    '2024-01-18', 'completed', 'Los Angeles'),
    (11, NULL, '2024-01-22', 'completed', 'Austin'),
    (4,  30,    '2024-01-25', 'pending',   'Chicago'),
    (6,  3,    '2024-02-02', 'completed', 'Seattle'),
    (8,  NULL, '2024-02-05', 'completed', 'Houston'),
    (1,  2,    '2024-02-08', 'completed', 'New York'),
    (13, 28,    '2024-02-11', 'completed', 'Phoenix'),
    (10, NULL, '2024-02-14', 'refunded',  'Atlanta'),
    (15, 3,    '2024-02-18', 'completed', 'Portland'),
    (3,  NULL, '2024-02-21', 'completed', 'Miami'),
    (7,  2,    '2024-02-25', 'completed', 'San Francisco'),
    (12, 29,    '2024-03-01', 'completed', 'Denver'),
    (5,  NULL, '2024-03-04', 'completed', 'Seattle'),
    (9,  3,    '2024-03-08', 'cancelled', 'Boston'),
    (2,  2,    '2024-03-12', 'completed', 'Los Angeles'),
    (16, NULL, '2024-03-15', 'completed', 'Sao Paulo'),
    (1,  31,    '2024-03-19', 'completed', 'New York'),
    (14, NULL, '2024-03-23', 'completed', 'Chicago'),
    (11, 3,    '2024-03-27', 'completed', 'Austin'),
    (6,  2,    '2024-04-02', 'completed', 'Seattle'),
    (18, NULL, '2024-04-05', 'cancelled', 'Mumbai'),
    (8,  32,    '2024-04-09', 'completed', 'Houston'),
    (3,  NULL, '2024-04-12', 'completed', 'Miami'),
    (13, 3,    '2024-04-16', 'completed', 'Phoenix'),
    (7,  2,    '2024-04-20', 'completed', 'San Francisco'),
    (15, NULL, '2024-04-24', 'completed', 'Portland'),
    (10, 7,    '2024-04-28', 'completed', 'Atlanta'),
    (1,  2,    '2024-05-02', 'completed', 'New York'),
    (5,  3,    '2024-05-06', 'completed', 'Seattle'),
    (9,  NULL, '2024-05-10', 'completed', 'Boston'),
    (17, 2,    '2024-05-14', 'completed', 'Toronto'),
    (2,  2,    '2024-05-18', 'pending',   'Los Angeles'),
    (12, NULL, '2024-05-22', 'completed', 'Denver'),
    (11, 3,    '2024-05-26', 'completed', 'Austin'),
    (4,  26,    '2024-05-30', 'completed', 'Chicago'),
    (6,  2,    '2024-06-03', 'completed', 'Seattle'),
    (7,  NULL, '2024-06-07', 'completed', 'San Francisco'),
    (1,  3,    '2024-06-11', 'completed', 'New York'),
    (15, 26,    '2024-06-15', 'completed', 'Portland'),
    (9,  2,    '2024-06-20', 'completed', 'Boston');

INSERT INTO order_items (order_id, product_id, quantity, unit_place) VALUES
    (136, 33,  1, 19.99), (136, 34,  1, 74.99),
    (137, 43,  2, 42.00), (137, 46,  1, 16.99),
    (138, 37,  1, 129.00),
    (139, 53,  2, 22.00),
    (140, 41,  1, 54.99), (140, 42,  1, 44.50),
    (141, 48,  3, 14.99), (141, 50,  1, 89.00),
    (142, 54,  1, 75.00), (142, 56,  1, 39.99),
    (143, 36,  1, 249.99),
    (144, 38,  1, 39.99), (144, 39,  2, 24.99),
    (145, 58,  2, 18.50), (145, 61,  1, 15.99),
    (146, 34,  1, 79.99), (146, 33,  2, 19.99),
    (147, 45,  1, 45.00), (147, 44,  1, 38.50),
    (148, 59,  1, 49.99),
    (149, 62,  1, 65.00), (149, 38,  1, 39.99),
    (150, 49,  1, 59.99),
    (151, 35,  1, 34.50), (151, 37,  1, 129.00),
    (152, 51,  1, 49.99), (152, 48,  2, 14.99),
    (153, 55,  1, 110.00),
    (154, 57,  4, 12.99),
    (155, 40,  1, 89.99),
    (156, 52,  1, 69.99),
    (157, 43,  1, 42.00), (157, 47,  1, 18.99),
    (158, 41,  1, 54.99),
    (159, 56,  2, 39.99), (159, 53,  1, 22.00),
    (160, 38,  1, 39.99),
    (161, 54,  1, 75.00),
    (162, 42,  1, 44.50), (162, 39,  1, 24.99),
    (163, 61,  3, 15.99),
    (164, 45,  1, 45.00),
    (165, 37,  1, 129.00), (165, 35,  1, 34.50),
    (166, 50,  1, 89.00), (166, 48,  1, 14.99),
    (167, 46,  2, 16.99), (167, 44,  1, 38.50),
    (168, 43,  1, 39.99),
    (169, 34,  1, 79.99),
    (170, 41,  1, 54.99), (170, 42,  1, 44.50),
    (171, 62,  1, 65.00),
    (172, 36,  1, 249.99),
    (173, 55,  1, 110.00),
    (174, 53,  2, 22.00), (174, 57,  2, 12.99),
    (175, 51,  1, 49.99),
    (176, 38,  1, 39.99), (176, 40,  1, 89.99),
    (177, 33,  1, 19.99), (177, 34,  1, 79.99),
    (178, 59,  1, 49.99),
    (179, 49,  1, 59.99), (179, 48,  1, 14.99),
    (180, 62,  1, 65.00), (180, 58,  1, 18.50);

    SELECT * FROM orders ;
   
   -- checking the iteam in per orders ,
   -- order id 149  has 92 , 93  order_items
   SELECT * FROM order_items 
   WHERE order_id = 149 ;

   DELETE FROM orders
   WHERE order_id = 149

--  now if i exicute this again then there is no data  and also 149  is deleted because it hase ON DELETE CASCADE
SELECT * FROM order_items 
   WHERE order_id = 149 ;
