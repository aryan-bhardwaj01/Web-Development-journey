-- ============================================================
-- DDL (Data Definition Language)
-- Topic: Dropping a Column from an Existing Table
-- Purpose: Understand how to remove an existing column
--          from a table.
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


-- 2. ALTER TABLE - DROP COLUMN
-- ALTER TABLE is used to modify the structure of an existing table.
-- DROP COLUMN removes the specified column from the table.
-- It also removes the data stored in that column.
--
-- Here, address_detail is the column being removed.
-- The column must already exist in the employees table
-- before this statement can be executed.

ALTER TABLE employees
DROP COLUMN address_detail ;


-- 3. VIEW TABLE RECORDS
-- SELECT * retrieves all remaining columns and records
-- from the employees table.
-- The removed column will no longer appear in the result.

SELECT * FROM employees