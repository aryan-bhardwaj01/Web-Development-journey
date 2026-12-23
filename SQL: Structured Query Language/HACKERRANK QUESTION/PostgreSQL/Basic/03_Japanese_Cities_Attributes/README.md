# 03 - Japanese Cities' Attributes

**Platform:** HackerRank  
**Category:** SQL - Basic Select  
**Difficulty:** Easy  
**Language:** PostgreSQL

## 1. Problem Statement

Query all attributes of every Japanese city in the `CITY` table.

The `COUNTRYCODE` for Japan is `JPN`.

## 2. Table Schema

The question provides the following `CITY` table:

![CITY Table Schema](https://s3.amazonaws.com/hr-challenge-images/8137/1449729804-f21d187d0f-CITY.jpg)

## 3. Approach

To solve this problem, we need to retrieve all records belonging to Japanese cities.

1. Use `SELECT *` to retrieve all columns from the `CITY` table.
2. Use the `WHERE` clause to filter the records.
3. Apply the equality operator (`=`) to check whether `COUNTRYCODE` is equal to `'JPN'`.

Only the records satisfying this condition will be returned.

## 4. SQL Concepts Used

| Concept | Description |
|---|---|
| `SELECT *` | Retrieves all columns from a table. |
| `FROM` | Specifies the table from which data is retrieved. |
| `WHERE` | Filters records based on a specified condition. |
| `=` | Checks whether a value matches a specified value. |

## 5. Solution

See [`solution.sql`](./solution.sql).

## 6. Key Learnings

- How to retrieve all columns using `SELECT *`.
- How to filter records using the `WHERE` clause.
- How to use the equality operator (`=`) for matching specific values.
- How to filter records based on a country's country code.