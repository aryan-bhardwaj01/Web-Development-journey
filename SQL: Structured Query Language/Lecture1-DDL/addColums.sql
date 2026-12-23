-- ============================================================
-- DDL (Data Definition Language)
-- Topic: Adding a New Column to an Existing Table
-- Purpose: Understand how to modify an existing table by
--          adding a new column.
-- ============================================================


-- 1. CREATE EMPLOYEES TABLE
-- CREATE TABLE creates the employees table with its columns,
-- data types and constraints.
-- This table acts as the initial structure before adding
-- the new employee_address column.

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


-- 2. ALTER TABLE - ADD COLUMN
-- ALTER TABLE is used to modify the structure of an existing table.
-- ADD COLUMN adds a new column to the employees table.
--
-- employee_address uses VARCHAR(200) to store address information.
-- NOT NULL prevents the column from storing NULL values.
-- DEFAULT 'N/A' assigns 'N/A' when no value is provided.
-- Existing rows also receive the default value when this
-- column is added to the table.

ALTER TABLE employees
ADD COLUMN employee_address VARCHAR(200) NOT NULL DEFAULT 'N/A' ;


-- 3. VIEW TABLE RECORDS
-- SELECT * retrieves all columns and records from the employees table.
-- This allows us to view the table after adding the new column.

SELECT  * FROM employees