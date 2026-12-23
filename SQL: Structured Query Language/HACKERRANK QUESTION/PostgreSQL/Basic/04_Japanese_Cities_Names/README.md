# 04 - Japanese Cities' Names

**Platform:** HackerRank  
**Category:** SQL - Basic Select  
**Difficulty:** Easy  
**Language:** PostgreSQL

## 1. Problem Statement

Query the names of all Japanese cities in the `CITY` table.

The `COUNTRYCODE` for Japan is `JPN`.

## 2. Table Schema

The question provides the following `CITY` table:

![CITY Table Schema](https://s3.amazonaws.com/hr-challenge-images/8137/1449729804-f21d187d0f-CITY.jpg)

## 3. Approach

To solve this problem, we need to retrieve only the names of Japanese cities.

1. Use `SELECT NAME` to retrieve only the `NAME` column from the `CITY` table.
2. Use the `WHERE` clause to filter the records.
3. Apply the equality operator (`=`) to check whether `COUNTRYCODE` is equal to `'JPN'`.

Only the city names belonging to Japan will be returned.

## 4. SQL Concepts Used

| Concept | Description |
|---|---|
| `SELECT NAME` | Retrieves only the NAME column. |
| `FROM` | Specifies the table from which data is retrieved. |
| `WHERE` | Filters records based on a specified condition. |
| `=` | Checks whether a value matches a specified value. |

## 5. Solution

See [`solution.sql`](./solution.sql).

## 6. Key Learnings

- How to retrieve a specific column using the `SELECT` statement.
- How to filter records using the `WHERE` clause.
- How to use the equality operator (`=`) to match a specific country code.
- Difference between retrieving all columns using `SELECT *` and retrieving a specific column using `SELECT NAME`.
