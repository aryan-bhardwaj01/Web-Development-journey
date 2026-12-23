# Select All

**Platform:** HackerRank  
**Category:** SQL - Basic Select  
**Difficulty:** Easy  
**Language:** PostgreSQL

## 1. Problem Statement

Query all columns (attributes) for every row in the `CITY` table.

## 2. Table Schema

The question provides the following `CITY` table:

![CITY Table Schema](https://s3.amazonaws.com/hr-challenge-images/8137/1449729804-f21d187d0f-CITY.jpg)

## 3. Approach

To solve this problem, we need to retrieve every column and every row from the `CITY` table.

We use the asterisk (`*`) wildcard in the `SELECT` statement because the question asks for all columns.

Since the question does not specify any filtering conditions, we do not need a `WHERE` clause.

## 4. SQL Concepts Used

| Concept | Description |
|---|---|
| `SELECT` | Retrieves data from a table. |
| `*` (Asterisk) | Wildcard that represents all columns. |
| `FROM` | Specifies the table from which data is retrieved. |

## 5. Solution

See [`solution.sql`](./solution.sql).

## 6. Key Learnings

- How to retrieve all columns using `SELECT *`.
- How to specify a table using the `FROM` clause.
- When no `WHERE` clause is used, all rows from the specified table are returned.