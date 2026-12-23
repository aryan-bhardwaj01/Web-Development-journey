-- delete data
SELECT *
FROM departments;
DELETE FROM departments
WHERE department_id = 4;
-- checking the iteam in per orders ,
-- order id 149  has 92 , 93  order_items
SELECT *
FROM order_items
WHERE order_id = 149;
DELETE FROM orders
WHERE order_id = 149 --  now if i exicute this again then there is no data  and also 149  is deleted because it hase ON DELETE CASCADE
SELECT *
FROM order_items
WHERE order_id = 149;