SELECT * FROM books;
SELECT * FROM branch;
SELECT * from employee;
SELECT * FROM issued_status;
SELECT * FROM members;
SELECT * from return_status;

--Project Task

--Task 1. Create a New Book Record --'978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.'

INSERT INTO books(isbn,book_title,category,rental_price,status,author,publisher)
VALUES
('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.');
SELECT * FROM books;


--Task 2. Update an existing member address

UPDATE members
SET member_address = '126 main st'
WHERE member_id = 'C101'
select * from members;


-- Task 3: Delete a Record from the Issued Status Table 
-- Objective: Delete the record with issued_id = 'IS121' from the issued_status table.

SELECT * from issued_status
Where issued_id = 'IS121'

Delete from issued_status
where issued_id = 'IS121'


-- Task 4: Retrieve All Books Issued by a Specific Employee 
-- Objective: Select all books issued by the employee with emp_id = 'E101'.

Select * from issued_status
where issued_emp_id = 'E101'


-- Task 5: List Members Who Have Issued More Than One Book 
-- Objective: Use GROUP BY to find members who have issued more than one book.

Select 
	issued_emp_id,
	count(issued_id) as total_book_issued
FROM issued_status
GROUP BY issued_emp_id
HAVING COUNT(issued_id) > 1;


-- Task 6: Create Summary Tables: Used CTAS to generate new tables based on query results - each book and total book_issued_cnt

CREATE TABLE issued_books_counts
AS
SELECT 
	b.isbn,
	b.book_title,
	COUNT(ist.issued_book_isbn) as no_issued_books
FROM books as b
JOIN
issued_status as ist
ON ist.issued_book_isbn = b.isbn
GROUP By b.isbn, b.book_title;

SELECT * from issued_books_counts;


-- Task 7. Retrieve All Books in a Specific Category

Select * from books
where category = 'Classic'


-- Task 8: Find Total Rental Income by Category

Select 
	b.category,
	SUM(b.rental_price),
	COUNT(*)
from books as b
JOIN 
issued_status as ist
on ist.issued_book_isbn = b.isbn
Group by b.category;


--Task 9. List Members Who Registered in the Last 180 Days

INSERT INTO members(member_id,member_name,member_address,reg_date)
VALUES
('C129', 'sam', '145 Main St', '2026-03-01'),
('C130', 'john', '133 Main St', '2026-03-04');


SELECT * from members
where reg_date >= CURRENT_DATE - Interval '180 days'


-- Task 10. List Employees with Their Branch Manager's Name and their branch details

Select * from employee
select * from branch

Select 
	e1.*,
	e2.emp_name as manager
From employee as e1
JOIN
branch as b
ON b.branch_id = e1.branch_id
JOIN
employee as e2
ON b.manager_id = e2.emp_id


-- Task 11. Create a Table of Books with Rental Price Above a Certain Threshold 7USD

CREATE TABLE books_price_greater_than_seven
AS 
Select * from books
where rental_price > 7

SELECT * from books_price_greater_than_seven


-- Task 12: Retrieve the List of Books Not Yet Returned

Select
	DISTINCT ist.issued_book_name
FROM issued_status as ist
LEFT JOIN
return_status as rs
ON ist.issued_id = rs.issued_id
Where rs.return_id is NULL
