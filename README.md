# SQL-Task6-Subqueries_and_Nestedqueries

This repository contains the SQL script for **Task 6** of the SQL Developer Internship.  
It demonstrates how to use **subqueries** and **nested queries** in various parts of SQL statements using the existing **Library Management System** database.

## Prerequisite
Before running this script, please make sure you have already created the tables from **Task 1**.  
You can find it here: [Library-Management-Schema](https://github.com/aasritha-atluri/Library-Management-Schema) and also insert data from **SQL-Task 2**.


## Objective
To learn how to write advanced SQL queries using **scalar**, **correlated**, and **nested subqueries** in different clauses.


## Tools
- **MySQL Workbench**
- **DB Browser for SQLite**


## Prerequisite
Before running this script, ensure that:
- You have already created the **Library Management System** database from **Task 1**.
- Tables like `Book`, `Author`, `BookAuthor`, `Member`, and `TransactionRecord` exist.


## What is Covered

1. **Subquery in SELECT**
   - Shows each book along with how many times it was borrowed.

2. **Subquery in WHERE**
   - Finds members who borrowed more books than the average member.
   - Find members who borrowed the most books

3. **Subquery with IN**
   - Finds authors who wrote books that are currently unavailable.

4. **Subquery with EXISTS (Correlated Subquery)**
   - Lists members who have at least one overdue book.
   - List members who borrowed at least one book.

5. **Subquery in FROM**
   - Displays the most borrowed book using a derived table.


## Files
- **task6.sql** - SQL script containing all subquery and nested query examples.
- **README.md** - Demonstration.

## How to Run

1. Open **MySQL Workbench** or **DB Browser for SQLite**.  
2. Make sure your **Library Management System** schema is already created.  
3. Run the script `task6.sql`.  
