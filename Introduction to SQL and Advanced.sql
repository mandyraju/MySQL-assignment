/*Question 1: Explain the fundamental differences between DDL, DML, and DQL commands in SQL.
 Provide one example for each type of command.
 
Answer:

SQL commands are classified based on their functionality into Data Definition Language (DDL),
 Data Manipulation Language (DML), and Data Query Language (DQL).

DDL (Data Definition Language):
DDL commands are used to define and modify the structure of database schema objects such as tables,
 views, and indexes. These commands do not manipulate data; instead, they change the schema itself.
Example:*/

create database Introduction_to_SQL; 
use Introduction_to_SQL; 
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT);
    
    
-- DML (Data Manipulation Language):
-- DML commands are used to insert, update, delete, or retrieve data from existing tables. 
-- Unlike DDL, these commands modify or use the actual data stored in the database.
-- Example:
INSERT INTO students (id, name, age) VALUES (1, 'Amit', 22);
-- DQL (Data Query Language):
-- DQL commands are used to query and fetch data from the database
-- usually for data analysis and reporting, without altering the data itself.
-- Example:

SELECT name, age FROM students WHERE age > 20;

-- Question 2: What is the purpose of SQL constraints? Name and describe three common types of constraints, 
-- providing a simple scenario where each would be useful.

/* Answer:

SQL constraints are rules applied to table columns to enforce data integrity, consistency,
 and reliability within a database. They prevent invalid data from being inserted into the table.

Three common types of constraints are:

PRIMARY KEY Constraint:
Uniquely identifies each record in a table and does not allow NULL values.
 Useful when each record must be distinct, e.g., in a students table, the id column should
 be a primary key so that every student has a unique identification number.
 
 FOREIGN KEY Constraint:
Ensures referential integrity between two tables by linking a column in one table to the primary key of another.
 For example, the student_id in a grades table can be a foreign key referencing the
 id in the students table, making sure only registered students can have grades entered.

UNIQUE Constraint:
Ensures all values in a column are different from each other, but allows one NULL (depending on the SQL dialect).
 For instance, in a users table, the email column should have a unique constraint
 to prevent duplicate registrations with the same email address.*/ 
 
 /* Question 3: Explain the difference between LIMIT and OFFSET clauses in SQL. 
 How would you use them together to retrieve the third page of results, assuming each page has 10 records?
Answer:

LIMIT:
Specifies the maximum number of records to return from the query result.

OFFSET:
Skips a specified number of records before starting to return results.

To get the third page of results with 10 records per page, skip the first 20 records (2 pages × 10 records) with OFFSET, 
and then use LIMIT to return the next 10 records.*/
SELECT * FROM table_name
ORDER BY some_column
LIMIT 10 OFFSET 20;

/* Question 4: What is a Common Table Expression (CTE) in SQL, and what are its main benefits?
 Provide a simple SQL example demonstrating its usage.
Answer:

A Common Table Expression (CTE) is a temporary result set which can be referenced within a SELECT, INSERT, UPDATE, or DELETE statement.
 It increases code readability, allows for recursive queries, and helps break down complex queries into simpler parts.

Benefits:

Improves query organization and readability.

Facilitates recursive queries (such as hierarchical data).

Can simplify maintenance of complex SQL queries.*/ 
WITH HighScorers AS (
    SELECT student_id, marks
    FROM exam_results
    WHERE marks > 80
)
SELECT student_id FROM HighScorers;

-- Here, the CTE named HighScorers temporarily stores all students scoring above 80, making the main query easier to read and maintain.

/* Question 5: Describe the concept of SQL Normalization and its primary goals. Briefly explain the first three normal forms (1NF, 2NF, 3NF)
Answer:

Normalization is the process of organizing data in a database to minimize redundancy and ensure data integrity. 
Its main goals are to eliminate duplicate data, ensure logical data storage, and facilitate efficient data manipulation.

The first three normal forms are:

First Normal Form (1NF):
All columns must contain atomic (indivisible) values, and each record must be unique. 
For example, a table where the hobbies column stores only one hobby per row is in 1NF.

Second Normal Form (2NF):
The table must be in 1NF, and all non-key columns must be fully dependent on the primary key.
 This removes partial dependencies. For instance, in a table with a composite key,
 columns must depend on the entire key, not just a part.

Third Normal Form (3NF):
The table must be in 2NF, and all columns must depend only on the primary key, 
not on other non-key columns, removing transitive dependencies. 
This ensures that non-key attributes do not depend on other non-key attributes.*/

-- Question 6 : Create a database named ECommerceDB and perform the following
-- tasks:
-- answer:

-- 1. Create the database
CREATE DATABASE IF NOT EXISTS ECommerceDB;
USE ECommerceDB;

-- 2. Create Categories table
CREATE TABLE Categories (
  CategoryID INT PRIMARY KEY,
  CategoryName VARCHAR(50) NOT NULL UNIQUE
);

-- 3. Create Products table
CREATE TABLE Products (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(100) NOT NULL UNIQUE,
  CategoryID INT,
  Price DECIMAL(10,2) NOT NULL,
  StockQuantity INT,
  FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- 4. Create Customers table
CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  CustomerName VARCHAR(100) NOT NULL,
  Email VARCHAR(100) UNIQUE,
  JoinDate DATE
);

-- 5. Create Orders table
CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  CustomerID INT,
  OrderDate DATE NOT NULL,
  TotalAmount DECIMAL(10,2),
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 6. Insert records into Categories
INSERT INTO Categories (CategoryID, CategoryName) VALUES
  (1, 'Electronics'),
  (2, 'Books'),
  (3, 'Home Goods'),
  (4, 'Apparel');

-- 7. Insert records into Products
INSERT INTO Products (ProductID, ProductName, CategoryID, Price, StockQuantity) VALUES
  (101, 'Laptop Pro', 1, 1200.00, 50),
  (102, 'SQL Handbook', 2, 45.50, 200),
  (103, 'Smart Speaker', 1, 99.99, 150),
  (104, 'Coffee Maker', 3, 75.00, 80),
  (105, 'Novel The Great SQL', 2, 25.00, 120),
  (106, 'Wireless Earbuds', 1, 150.00, 100),
  (107, 'Blender X', 3, 120.00, 60),
  (108, 'T-Shirt Casual', 4, 20.00, 300);

-- 8. Insert records into Customers
INSERT INTO Customers (CustomerID, CustomerName, Email, JoinDate) VALUES
  (1, 'Alice Wonderland', 'alice@example.com', '2023-01-10'),
  (2, 'Bob the Builder', 'bob@example.com', '2022-11-25'),
  (3, 'Charlie Chaplin', 'charlie@example.com', '2023-03-01'),
  (4, 'Diana Prince', 'diana@example.com', '2021-04-26');

-- 9. Insert records into Orders
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
  (1001, 1, '2023-04-26', 1245.50),
  (1002, 2, '2023-10-12', 99.99),
  (1003, 1, '2023-07-01', 145.00),
  (1004, 3, '2023-01-14', 150.00),
  (1005, 2, '2023-09-24', 120.00),
  (1006, 1, '2023-06-19', 20.00);

/* Question 7 : Generate a report showing CustomerName, Email, and the
TotalNumberofOrders for each customer. Include customers who have not placed
any orders, in which case their TotalNumberofOrders should be 0. Order the results
by CustomerName.
Answer :*/ 
SELECT
  c.CustomerName,
  c.Email,
  COUNT(o.OrderID) AS TotalNumberofOrders
FROM
  Customers c
  LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY
  c.CustomerID, c.CustomerName, c.Email
ORDER BY
  c.CustomerName;

/* Question 8 : Retrieve Product Information with Category: Write a SQL query to
display the ProductName, Price, StockQuantity, and CategoryName for all
products. Order the results by CategoryName and then ProductName alphabetically.
Answer :*/ 
SELECT
  p.ProductName,
  p.Price,
  p.StockQuantity,
  c.CategoryName
FROM
  Products p
  JOIN Categories c ON p.CategoryID = c.CategoryID
ORDER BY
  c.CategoryName,
  p.ProductName;
/* Question 9 : Write a SQL query that uses a Common Table Expression (CTE) and a
Window Function (specifically ROW_NUMBER() or RANK()) to display the
CategoryName, ProductName, and Price for the top 2 most expensive products in
each CategoryName.
Answer :*/ 
WITH RankedProducts AS (
  SELECT
    c.CategoryName,
    p.ProductName,
    p.Price,
    ROW_NUMBER() OVER (
      PARTITION BY c.CategoryName
      ORDER BY p.Price DESC
    ) AS rn
  FROM
    Products p
    JOIN Categories c ON p.CategoryID = c.CategoryID
)
SELECT
  CategoryName,
  ProductName,
  Price
FROM
  RankedProducts
WHERE
  rn <= 2;
/* Question 10 : You are hired as a data analyst by Sakila Video Rentals, a global movie
rental company. The management team is looking to improve decision-making by
analyzing existing customer, rental, and inventory data.
Using the Sakila database, answer the following business questions to support key strategic
initiatives.
Tasks & Questions:
1. Identify the top 5 customers based on the total amount they’ve spent. Include customer
name, email, and total amount spent.
2. Which 3 movie categories have the highest rental counts? Display the category name
and number of times movies from that category were rented.
3. Calculate how many films are available at each store and how many of those have
never been rented.
4. Show the total revenue per month for the year 2023 to analyze business seasonality.
5. Identify customers who have rented more than 10 times in the last 6 months.*/ 

-- answer
-- 1.Top 5 customers by total spent 
use sakila;
SELECT
  c.first_name,
  c.last_name,
  c.email,
  SUM(p.amount) AS total_spent
FROM
  customer c
  JOIN payment p ON c.customer_id = p.customer_id
GROUP BY
  c.customer_id
ORDER BY
  total_spent DESC
LIMIT 5;

-- 2.Top 3 movie categories by rental count
SELECT
  cat.name AS category_name,
  COUNT(*) AS rental_count
FROM
  rental r
  JOIN inventory i ON r.inventory_id = i.inventory_id
  JOIN film_category fc ON i.film_id = fc.film_id
  JOIN category cat ON fc.category_id = cat.category_id
GROUP BY
  cat.category_id, cat.name
ORDER BY
  rental_count DESC
LIMIT 3;

-- 3. Films available at each store & never rented

SELECT
  s.store_id,
  COUNT(i.inventory_id) AS total_films,
  SUM(CASE WHEN r.rental_id IS NULL THEN 1 ELSE 0 END) AS never_rented
FROM
  store s
  JOIN inventory i ON s.store_id = i.store_id
  LEFT JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY
  s.store_id;


-- 4. Total revenue per month for 2023
SELECT
  DATE_FORMAT(p.payment_date, '%Y-%m') AS month,
  SUM(p.amount) AS total_revenue
FROM
  payment p
WHERE
  YEAR(p.payment_date) = 2023
GROUP BY
  month
ORDER BY
  month;
  
  -- 5 Customers with more than 10 rentals in last 6 months
  SELECT
  c.first_name,
  c.last_name,
  c.email,
  COUNT(r.rental_id) AS rental_count
FROM
  customer c
  JOIN rental r ON c.customer_id = r.customer_id
WHERE
  r.rental_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY
  c.customer_id
HAVING
  rental_count > 10;








