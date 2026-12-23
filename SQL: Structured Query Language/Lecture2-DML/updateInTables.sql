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