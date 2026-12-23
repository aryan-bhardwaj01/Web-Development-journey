# 05 - Weather Observation Station 1

**Platform:** HackerRank  
**Category:** SQL - Basic Select  
**Difficulty:** Easy  
**Language:** PostgreSQL

## 1. Problem Statement

Query a list of `CITY` and `STATE` from the `STATION` table.

## 2. Table Schema

The question provides the following `STATION` table:

![STATION Table Schema](https://s3.amazonaws.com/hr-challenge-images/9336/1449345840-5f0a551030-Station.jpg)

## 3. Approach

To solve this problem, we need to retrieve the city names and their corresponding states from the `STATION` table.

1. Use `SELECT CITY, STATE` to retrieve only the `CITY` and `STATE` columns.
2. Use the `FROM` clause to specify the `STATION` table.
3. No `WHERE` clause is required because the question asks for the list without specifying any filtering condition.

The query returns the `CITY` and `STATE` values for all rows in the table.

## 4. SQL Concepts Used

| Concept | Description |
|---|---|
| `SELECT` | Retrieves specific columns from a table. |
| `FROM` | Specifies the table from which data is retrieved. |
| Column selection | Allows us to retrieve only the required columns instead of all columns. |

## 5. Solution

See [`solution.sql`](./solution.sql).

## 6. Key Learnings

- How to retrieve multiple specific columns using the `SELECT` statement.
- How to specify the source table using the `FROM` clause.
- How to retrieve all rows when no filtering condition is required.
- Difference between selecting specific columns and using `SELECT *`.