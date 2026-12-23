# Revising the Select Query II

**Platform:** HackerRank  
**Category:** SQL - Basic Select  
**Difficulty:** Easy  
**Language:** PostgreSQL

## 1. Problem Statement

Query the `NAME` field for all American cities in the `CITY` table with populations larger than `120000`.

The `CountryCode` for America is `USA`.

## 2. Table Schema

The question provides the following `CITY` table:

![CITY Table Schema](https://s3.amazonaws.com/hr-challenge-images/8137/1449729804-f21d187d0f-CITY.jpg)

## 3. Approach

To solve this problem, we need to retrieve city names that satisfy two conditions:

1. The `COUNTRYCODE` column must contain `'USA'`.
2. The `POPULATION` column must contain a value greater than `120000`.

Both conditions must be satisfied, so we use the `AND` logical operator.

Unlike the previous question, which asked for all columns, this question specifically asks for the `NAME` field. Therefore, we select only the `NAME` column instead of using `SELECT *`.

## 4. SQL Concepts Used

| Concept | Description |
|---|---|
| `SELECT NAME` | Retrieves only the NAME column. |
| `WHERE` | Filters records based on specified conditions. |
| `AND` | Requires both conditions to be TRUE. |
| `=` | Checks whether two values are equal. |
| `>` | Checks whether a value is greater than another value. |

## 5. Solution

See [`solution.sql`](./solution.sql).

## 6. Key Learnings

- How to retrieve a specific column using `SELECT`.
- How to filter records using multiple conditions.
- How to combine conditions using the `AND` operator.
- Difference between retrieving all columns using `SELECT *` and retrieving a specific column.