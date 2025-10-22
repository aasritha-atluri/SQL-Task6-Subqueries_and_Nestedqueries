-- Task 6: Subqueries and Nested Queries
-- Using Library Management System Database

-- Make sure to use the existing LibraryDB
USE librarydb;

-- Subquery in SELECT
-- Show each book and how many times it was borrowed
SELECT 
  b.title,
  (SELECT COUNT(*) 
   FROM TransactionRecord t 
   WHERE t.book_id = b.book_id) AS total_loans
FROM Book b;

-- Subquery in WHERE
-- Find members who borrowed the most books
SELECT m.name
FROM Member m
WHERE (
  SELECT COUNT(*)
  FROM TransactionRecord t
  WHERE t.member_id = m.member_id
) = (
  SELECT MAX(member_loans)
  FROM (
    SELECT COUNT(*) AS member_loans
    FROM TransactionRecord
    GROUP BY member_id
  ) AS sub
);

-- Subquery with IN
-- Find authors who wrote books that are currently unavailable
SELECT name
FROM Author
WHERE author_id IN (
  SELECT author_id
  FROM BookAuthor
  WHERE book_id IN (
    SELECT book_id
    FROM Book
    WHERE copies_available = 0
  )
);

-- Subquery with EXISTS (Correlated Subquery)
-- List members who have at least one overdue book
SELECT m.name
FROM Member m
WHERE EXISTS (
  SELECT 1
  FROM TransactionRecord t
  WHERE t.member_id = m.member_id
  AND t.status = 'Overdue'
);
-- List members who borrowed at least one book
SELECT m.name
FROM Member m
WHERE EXISTS (
  SELECT 1
  FROM TransactionRecord t
  WHERE t.member_id = m.member_id
);

-- Subquery in FROM
-- Find the most borrowed book using a derived table
SELECT b.title, borrow_counts.total_loans
FROM (
  SELECT book_id, COUNT(*) AS total_loans
  FROM TransactionRecord
  GROUP BY book_id
) AS borrow_counts
JOIN Book b ON b.book_id = borrow_counts.book_id
ORDER BY borrow_counts.total_loans DESC
LIMIT 1;
