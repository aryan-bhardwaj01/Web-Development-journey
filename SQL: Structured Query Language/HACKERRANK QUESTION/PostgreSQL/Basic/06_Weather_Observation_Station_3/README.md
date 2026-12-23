# 06 - Weather Observation Station 3

**Platform:** HackerRank  
**Category:** SQL - Basic Select  
**Difficulty:** Easy  
**Language:** PostgreSQL

## 1. Problem Statement

Query a list of `CITY` names from the `STATION` table for cities that have an even `ID` number.

Print the results in any order, but exclude duplicate city names from the answer.

## 2. Table Schema

The question provides the following `STATION` table:

![STATION Table Schema](https://s3.amazonaws.com/hr-challenge-images/9336/1449345840-5f0a551030-Station.jpg)

## 3. Approach

To solve this problem, we need to retrieve the names of cities whose IDs are even, without returning duplicate city names.

1. Use `SELECT DISTINCT CITY` to retrieve unique city names and eliminate duplicates.
2. Use the `FROM` clause to specify the `STATION` table.
3. Use the `WHERE` clause to filter records based on the ID column.
4. Apply the `MOD(ID, 2)` function to calculate the remainder when the ID is divided by 2.
5. Use `= 0` to select only those IDs whose remainder is zero, indicating that they are even numbers.

The question allows the results to be returned in any order, so an `ORDER BY` clause is not required.

## 4. SQL Concepts Used

| Concept | Description |
|---|---|
| `SELECT` | Retrieves data from a table. |
| `DISTINCT` | Eliminates duplicate values from the query result. |
| `FROM` | Specifies the table from which data is retrieved. |
| `WHERE` | Filters records based on a specified condition. |
| `MOD()` | Returns the remainder after dividing one number by another. |
| `=` | Checks whether two values are equal. |

## 5. Solution

See [`solution.sql`](./solution.sql).

## 6. Key Learnings

- How to retrieve unique values using `DISTINCT`.
- How to filter records using the `WHERE` clause.
- How to use the `MOD()` function to check whether a number is even or odd.
- An even number leaves a remainder of zero when divided by 2.
- How to eliminate duplicate city names from query results.