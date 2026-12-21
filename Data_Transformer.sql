-- Create Database
CREATE DATABASE Data_Transformer;

-- use Database
USE Data_Transformer;

-- Create Customers Table
 CREATE Table Customers(CustomerID INT Primary Key,
                       FirstName Varchar(90) NOT NULL,
                       LastName Varchar(90) NOT NULL,
                       Email varchar(150) NOT NULL,
                       RegistrationDate Date);

 -- Inserting records in Customers Table
INSERT INTO Customers VALUES
    (1,'John','Doe','john.doe@email.com','2022-03-15'),
    (2,'Jane','Smith','jane.smith@email.com','2021-11-02'),
    (3, 'Hetvi','Patel', 'Hetvi@gmail.com', '2026-10-10');

-- Retrieving the Customer Table
select * from Customers;

-- Create Orders Table
 CREATE Table Orders (OrderID INT Primary Key,
                      CustomerID INT ,
                       OrderDate Date NOT NULL,
                       TotalAmount Decimal(10,2) NOT NULL,
                       Foreign key (CustomerID) References Customers(CustomerID));

-- Inserting records in Orders table
INSERT INTO Orders VALUES
    (101,1,'2023-07-01',150.50),
    (102,2,'2023-07-03',200.75),
    (103, 1, '2023-07-05', 600.00),
    (104, 2, '2023-07-07', 1200.00);

 -- Retrieving the orders Table
SELECT * FROM Orders;

 -- Create Employees Table
 CREATE Table Employees(EmployeeID INT Primary Key,
                       FirstName Varchar(90) NOT NULL,
                       LastName Varchar(90) NOT NULL,
                       Department varchar(50) NOT NULL,
                       HireDate Date,
                       Salary Decimal(10,2) NOT NULL
                       );

 -- Inserting records in Employees table
INSERT INTO Employees VALUES
            (1,'Mark','Johnson','Sales','2020-01-15',50000.00),
            (2,'Susan','Lee','HR','2021-03-20',55000.00);

 -- Retrieving the Employees Table
SELECT * FROM Employees;

 -- INNER JOIN
Select * From customers INNER JOIN Orders ON 
 customers.CustomerID = Orders.CustomerID;

-- LEFT OUTER JOIN
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c LEFT JOIN Orders o
 ON c.CustomerID = o.CustomerID;

-- RIGHT OUTER JOIN
 SELECT o.OrderID,c.CustomerID,o.OrderDate,c.FirstName,c.LastName,o.TotalAmount 
from Customers AS c RIGHT JOIN Orders AS o ON c.CustomerID = o.CustomerID;

 -- FULL OUTER JOIN 
 SELECT o.OrderID,c.CustomerID,o.OrderDate,c.FirstName,c.LastName,o.TotalAmount 
from Customers AS c LEFT join Orders AS o ON c.CustomerID = o.CustomerID
UNION
SELECT o.OrderID,c.CustomerID,o.OrderDate,c.FirstName,c.LastName,o.TotalAmount 
from Customers AS c RIGHT join Orders AS o ON c.CustomerID = o.CustomerID;

 -- Subquery
SELECT *
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (
        SELECT AVG(TotalAmount)
        FROM Orders
    )
);

 -- Subquery
select employees.EmployeeID,employees.FirstName,employees.LastName 
from employees where employees.salary > (select AVG(Salary) from employees );

 -- Extracting the Year and Month from OrderDate 
SELECT OrderID,OrderDate,
    YEAR(OrderDate) AS year, 
    MONTH(OrderDate) AS month from Orders; 

 -- difference in days between two dates
SELECT OrderDate, CURDATE() as Current_Date, DATEDIFF(curDate(),OrderDate) AS Days_difference from Orders;

 -- Format the OrderDate
SELECT OrderID,OrderDate, DATE_FORMAT(OrderDate, '%d-%m-%Y') AS formatted_date from orders;

 -- Concatenate FirstName and LastName
SELECT 
    customerID,FirstName,LastName,
    CONCAT(FirstName, ' ', LastName) AS Full_Name
FROM customers;

 -- Replace part of a string
SELECT 
    CustomerId, 
    FirstName, 
    REPLACE(FirstName, 'John', 'Jonathan') AS Updated_Name
FROM customers;

 -- Converting FirstName to uppercase
SELECT 
    EmployeeID, 
     FirstName, 
    UPPER(FirstName) AS Uppercase_FirstName
FROM Employees;

 -- Converting LastName to lowercase
SELECT 
    EmployeeID, 
     LastName, 
    LOWER(LastName) AS lowercase_LastName
FROM Employees;

 -- Trim extra spaces from the Email
SELECT 
    customerID, 
    Email, 
    TRIM(Email) AS Clean_Email 
FROM customers;

 -- Calculate the running total of TotalAmount for each order
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (
           ORDER BY OrderDate, OrderID
       ) AS RunningTotal
FROM Orders;

 -- Rank orders based on TotalAmount
SELECT OrderID, TotalAmount,
       RANK() OVER ( ORDER BY TotalAmount DESC ) AS OrderRank
FROM Orders;

 -- Assign a discount based on TotalAmount
SELECT
    OrderID,
    TotalAmount,
    CASE
        WHEN TotalAmount >= 1000 THEN 10
        WHEN TotalAmount >= 500 THEN 5
        ELSE 0
    END AS Discount_Percentage
FROM Orders;

-- Categorize employees salaries as high, medium, or low
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary,
    CASE
        WHEN Salary >= 55000 THEN 'High Salary'
        WHEN Salary >= 40000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS Salary_Category
FROM Employees;






