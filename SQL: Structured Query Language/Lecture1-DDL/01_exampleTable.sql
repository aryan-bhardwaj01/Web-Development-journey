-- ============================================================
-- DDL (Data Definition Language)
-- Topic: Creating an Employee Table and Applying Constraints
-- Purpose: Understand different data types, constraints and
--          how they control the data stored in a table.
-- ============================================================


-- 1. CREATE EMPLOYEES TABLE
-- CREATE TABLE is used to create a new table.
-- Each column is assigned a data type and can have constraints
-- to control which values are allowed.
--
-- PRIMARY KEY: Uniquely identifies each employee and does not
--              allow NULL values.
-- SERIAL: Automatically generates sequential integer values.
-- NOT NULL: Prevents a column from storing NULL values.
-- UNIQUE: Prevents duplicate values in a column.
-- CHECK: Ensures that inserted values satisfy a given condition.
-- DEFAULT: Automatically provides a value when one is not supplied.
-- REFERENCES: Creates a foreign key relationship with another table.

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
-- ADD COLUMN adds a new column to the specified table.
--
-- Here, employee_status is added with:
-- DEFAULT: Assigns 'active' when no value is provided.
-- NOT NULL: Prevents NULL values in this column.
-- CHECK: Allows only 'active', 'on_leave' and 'terminated'.
--
-- This is an alternative example of adding the column
-- after the table has already been created.

ALTER TABLE employees
ADD COLUMN employee_status VARCHAR(15) NOT NULL DEFAULT 'active'
CHECK (
    employee_status IN ('active', 'on_leave', 'terminated')
);


-- 3. INSERT A NEW EMPLOYEE
-- INSERT INTO adds a new employee record to the employees table.
-- Only the columns specified in the INSERT statement receive
-- the supplied values.
--
-- employee_id is omitted, so SERIAL generates its value.
-- manager_id is explicitly assigned NULL because no manager
-- is provided for this employee.
-- is_active is omitted, so its DEFAULT value TRUE is used.

INSERT INTO employees(first_name , last_name ,email,job_title,salary,hire_date,employee_status,department_id ,manager_id) VALUES('aryan' ,'bhardwaj' ,'aryan@example','Software Engineer' ,1000000,CURRENT_DATE,'active',2,NULL)


-- 4. VIEW EMPLOYEE RECORDS
-- SELECT * retrieves all columns and records from the employees table.

SELECT * FROM employees


-- 5. INSERT AN EMPLOYEE WITH A BOOLEAN VALUE
-- Here, is_active is explicitly assigned FALSE.
-- When a value is provided, it overrides the column's DEFAULT value.
-- CURRENT_DATE returns the current date when the query is executed.

INSERT INTO employees(first_name , last_name ,email,job_title,salary, is_active ,hire_date,employee_status,department_id ,manager_id) VALUES('arun' ,'kumar' ,'kumar@example','Software Engineer' ,1000000,false ,CURRENT_DATE,'active',2,NULL)


-- 6. TESTING THE NOT NULL CONSTRAINT
-- The first_name column has a NOT NULL constraint.
-- Assigning NULL to first_name violates this constraint.
-- This statement is an example of how PostgreSQL prevents
-- missing values in columns where NOT NULL is defined.

INSERT INTO employees(first_name , last_name ,email,job_title,salary, is_active ,hire_date,employee_status,department_id ,manager_id) VALUES(NULL ,'kumar' ,'kumar@example','Software Engineer' ,1000000,false ,CURRENT_DATE,'active',2,NULL)


-- 7. TESTING THE CHECK CONSTRAINT
-- The salary column has a CHECK constraint requiring salary
-- to be greater than 10000.
-- The supplied salary value is 100, which does not satisfy
-- the condition and therefore violates the CHECK constraint.

INSERT INTO employees(first_name , last_name ,email,job_title,salary, hire_date,employee_status,department_id ,manager_id) VALUES('Ankit' ,'kumar' ,'kumar@example','sales' ,100 ,CURRENT_DATE,'active',2,NULL)




-- 8. INSERT AN EMPLOYEE WITH VALID VALUES
-- This statement supplies a salary greater than 10000
-- and a new email address.
-- The supplied values satisfy the CHECK and UNIQUE constraints,
-- provided the referenced department exists.

INSERT INTO employees(first_name , last_name ,email,job_title,salary, hire_date,employee_status,department_id ,manager_id) VALUES('Ankit' ,'kumar' ,'ankitkumar@example','sales' ,1000000 ,CURRENT_DATE,'active',2,NULL)


-- 9. VIEW EMPLOYEE RECORDS
-- Retrieve all columns and records from the employees table.

SELECT * FROM employees


-- 10. TESTING THE UNIQUE CONSTRAINT
-- The email column has a UNIQUE constraint.
-- This statement uses an email address that already exists
-- in the employees table.
-- PostgreSQL prevents duplicate email values.

INSERT INTO employees(first_name , last_name ,email,job_title,salary, hire_date,employee_status,department_id ,manager_id) VALUES('rahul' ,'kumar' ,'ankitkumar@example','sales' ,1000000 ,CURRENT_DATE,'active',2,NULL)