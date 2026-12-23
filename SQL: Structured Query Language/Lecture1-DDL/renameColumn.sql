-- ============================================================
-- DDL (Data Definition Language)
-- Topic: Renaming an Existing Column
-- Purpose: Understand how to add a column and change its
--          name without changing the existing column data.
-- ============================================================


-- 1. CREATE EMPLOYEES TABLE
-- CREATE TABLE creates the employees table with its initial
-- columns, data types and constraints.
-- This is the base table structure used for this exercise.

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY ,
    first_name VARCHAR(40) NOT NULL ,
    last_name  VARCHAR(40) NOT NULL ,
    email VARCHAR(150) NOT NULL UNIQUE ,
    phone_number VARCHAR(15) ,
    bio TEXT ,
    job_title VARCHAR(50) NOT NULL ,
    salary INT NOT NULL CHECK (salary > 10000) ,
    is_active BOOLEAN NOT NULL DEFAULT TRUE ,
    hire_date  DATE NOT NULL ,
    last_login TIMESTAMP ,
    employee_status VARCHAR(15) NOT NULL DEFAULT 'active' CHECK (
        employee_status IN ('active' , 'on_leave' , 'terminated')
        ),
    created_at TIMESTAMP NOT NULL DEFAULT  now(),
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id)

);


-- 2. ADD A NEW COLUMN
-- ALTER TABLE modifies the existing employees table.
-- ADD COLUMN creates a new column named employee_address.
-- VARCHAR(200) defines the maximum character length.
-- NOT NULL prevents NULL values.
-- DEFAULT 'N/A' provides a default value when no value is supplied.

ALTER TABLE employees
ADD COLUMN employee_address VARCHAR(200) NOT NULL DEFAULT 'N/A' ;


-- 3. RENAME COLUMN
-- ALTER TABLE is used to change the structure of an existing table.
-- RENAME COLUMN changes the name of an existing column.
--
-- Here, employee_address is renamed to address_detail.
-- Only the column name changes; the column's existing data
-- and data type are preserved.

ALTER TABLE employees
RENAME COLUMN employee_address TO address_detail ;