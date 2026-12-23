# Revising the Select Query

**Platform:** HackerRank  
**Category:** SQL - Basic Select  
**Difficulty:** Easy  
**Language:** PostgreSQL

## 1. Problem Statement

Query all columns for all American cities in the `CITY` table with populations larger than `100000`.

The `CountryCode` for America is `USA`.

## 2. Table Schema

The question provides the following `CITY` table:

![CITY Table Schema]( https://s3.amazonaws.com/hr-challenge-images/8137/1449729804-f21d187d0f-CITY.jpg )

## 3. Approach

To solve this problem, we need to retrieve cities that satisfy two conditions:

1. The `COUNTRYCODE` column must contain `'USA'`, which identifies American cities.
2. The `POPULATION` must be greater than `100000`.

Since both conditions must be satisfied, we use the `AND` logical operator.

We use `SELECT *` because the question asks us to retrieve all columns from the `CITY` table.

## 4. SQL Concepts Used

| Concept | Description |
|---|---|
| `SELECT *` | Retrieves all columns from a table. |
| `WHERE` | Filters records based on specified conditions. |
| `AND` | Requires both conditions to be TRUE. |
| `=` | Checks whether two values are equal. |
| `>` | Checks whether a value is greater than another value. |

## 5. Solution

The complete SQL solution is available in [`solution.sql`](./solution.sql).

## 6. Key Learnings

- How to retrieve all columns using `SELECT *`.
- How to filter records using the `WHERE` clause.
- How to combine multiple conditions using `AND`.
- How to use comparison operators to filter numerical and text values.

