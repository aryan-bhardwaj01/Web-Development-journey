-- ============================================================
-- DDL (Data Definition Language)
-- Topic: Creating Tables and Defining Constraints
-- Purpose: Create a departments table and understand how
--          to insert and retrieve records.
-- ============================================================


-- 1. CREATE TABLE
-- CREATE TABLE is used to create a new table in a database.
-- We define the column names, data types and constraints
-- while creating the table.

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY ,
    department_name VARCHAR(50) NOT NULL
) ;


-- 2. INSERT MULTIPLE RECORDS
-- INSERT INTO is used to add new records to an existing table.
-- We can insert multiple records in a single INSERT statement
-- by separating each set of values with a comma.
--
-- The department_id column is omitted because it uses SERIAL.
-- PostgreSQL automatically generates its value.
-- The department_name values are provided explicitly.

INSERT INTO departments(department_name) VALUES 
('Computer'),
('Electrical'),
('Mechanical') ;


-- 3. INSERT RECORD WITH AN EXPLICIT ID
-- We can also provide a value manually for a SERIAL column
-- instead of allowing PostgreSQL to generate it automatically.
-- Here, department_id is explicitly assigned the value 2.
-- The provided ID must not already exist because it is
-- the PRIMARY KEY and must be unique.

INSERT INTO departments (department_id ,department_name) VALUES 
(2 , 'Electrical');


-- 4. SELECT ALL RECORDS
-- SELECT is used to retrieve data from a table.
-- The asterisk (*) retrieves all columns from the table.
-- Since there is no WHERE condition, all available rows
-- are returned.

SELECT * FROM departments ;