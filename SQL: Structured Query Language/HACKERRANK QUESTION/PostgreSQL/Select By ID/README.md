# Select By ID

**Platform:** HackerRank  
**Category:** SQL - Basic Select  
**Difficulty:** Easy  
**Language:** PostgreSQL

## 1. Problem Statement

Query all columns for a city in the `CITY` table with the `ID` `1661`.

## 2. Table Schema

The question provides the following `CITY` table:

![CITY Table Schema](https://s3.amazonaws.com/hr-challenge-images/8137/1449729804-f21d187d0f-CITY.jpg)

## 3. Approach

To solve this problem, we need to retrieve the complete record of a city whose ID is `1661`.

1. Use `SELECT *` to retrieve all columns from the `CITY` table.
2. Use the `WHERE` clause to filter the records.
3. Apply the equality operator (`=`) to find the city whose `ID` is exactly `1661`.

Since the `ID` uniquely identifies a city, the query retrieves the record matching the specified ID.

## 4. SQL Concepts Used

| Concept | Description |
|---|---|
| `SELECT *` | Retrieves all columns from a table. |
| `FROM` | Specifies the table from which data is retrieved. |
| `WHERE` | Filters records based on a specified condition. |
| `=` | Checks whether a column value matches a specified value. |

## 5. Solution

See [`solution.sql`](./solution.sql).

## 6. Key Learnings

- How to retrieve all columns using `SELECT *`.
- How to filter a specific record using the `WHERE` clause.
- How to use the equality operator (`=`) to match an exact value.
- How to retrieve a record using its unique ID.