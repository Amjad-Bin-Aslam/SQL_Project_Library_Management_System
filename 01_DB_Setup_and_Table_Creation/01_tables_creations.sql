-- Library Mangement System

-- Creating branch Table
DROP TABLE IF EXISTs branch;
Create Table branch
	(
	branch_id Varchar(10) Primary key,
	manager_id Varchar(10),
	branch_address Varchar(50),
	contact_no Varchar(10)
	);

-- creating employee TABLE
DROP TABLE if exists employee;
CREATE TABLE employee
	(
	emp_id VARCHAR(10) PRIMARY KEY,
	emp_name varchar(25),
	position VARCHAR(25),
	salary INT,
	branch_id Varchar(25)
	);

-- Creating Books TABLE
DROP TABLE IF EXISTS books;
CREATE Table books
	(
	isbn VARCHAR(20) PRIMARY key,
	book_title VARCHAR(75),
	category VARCHAR(15),
	rental_price float,
	status VARCHAR(15),
	author VARCHAR(35),
	publisher VARCHAR(55)
	);

-- creating members table
DROP Table if exists members;
CREATE table members
	(
	member_id VARCHAR(20) PRIMARY key,
	member_name VarChar(25),
	member_address Varchar(75),
	reg_date date
	)
	
-- creating issueed_status TABLE
DROP TABLE IF EXISTS issued_status;
CREATE TABLE issued_status
	 (
	issued_id Varchar(10) primary key,
	issued_member_id VARCHAR(10),
	issued_book_name VARCHAR(75),
	issued_date DATE,
	issued_book_isbn VARCHAR(25),
	issued_emp_id VARCHAR(10)
	 );

-- creating return_status TABLE
DROP TABLE IF exists return_status;
CREATE TABLE return_status
	(
	return_id VARCHAR(10) Primary key,
	issued_id Varchar(10),
	return_book_name VARCHAR(75),
	return_date DATE,
	return_book_isbn VARCHAR(20)
	);

