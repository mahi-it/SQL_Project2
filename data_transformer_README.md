# Data Transformer – SQL Project

## About the Project

Data Transformer is a comprehensive SQL project designed to strengthen practical knowledge of advanced SQL operations. The project simulates a Corporate Data Analysis System and focuses on transforming and manipulating data for reporting, analysis, and complex queries.

It covers customer information management, sales transaction processing, and employee performance data using joins, subqueries, date and string functions, window functions, and CASE expressions.

## Technologies Used

- MySQL
- SQL

## Database Tables

The project contains three relational tables:

1. **Customers:** Stores customer information, including CustomerID, FirstName, LastName, Email, and RegistrationDate. Sample records include John Doe and Jane Smith.
2. **Orders:** Stores sales transaction information, including OrderID, CustomerID, OrderDate, and TotalAmount. Sample orders include OrderIDs 101 and 102.
3. **Employees:** Stores employee information, including EmployeeID, FirstName, LastName, Department, HireDate, and Salary. Sample employees include Mark Johnson from Sales and Susan Lee from HR.

## Key Features

- Combine customer and order information using INNER JOIN, LEFT JOIN, RIGHT JOIN, and FULL OUTER JOIN concepts.
- Use subqueries to identify customers with high-value orders and employees earning above the average salary.
- Transform date and string values using SQL functions.
- Apply window functions to calculate running totals and rank orders.
- Use CASE expressions to categorize salaries and assign order discounts.

## How to Run

1. Install MySQL Server or MySQL Workbench.
2. Open MySQL Workbench and connect to your MySQL server.
3. Create or select a database for the Data Transformer project.
4. Create the Customers, Orders, and Employees tables using the required fields.
5. Insert the sample records into the respective tables.
6. Write and execute the assigned SQL queries.
7. Review the query results to verify the joins, calculations, and data transformations.

## Learning Outcomes

- Understanding advanced SQL operations and relational data analysis.
- Retrieving related information using different types of joins.
- Writing and using subqueries to answer data-related questions.
- Applying date and string manipulation functions.
- Using window functions such as running totals and RANK().
- Applying CASE expressions to categorize and transform data.

## Conclusion

Data Transformer provides hands-on experience with advanced SQL concepts through a corporate data analysis scenario. By working with customer, order, and employee information, students can develop skills in joining tables, querying data, performing calculations, and preparing information for reporting and analysis.

## Project Structure

```text
SQL_Project_2/
│
├── data_transformer.sql
└── README.md
```

## Project Instructions

- Complete all assigned tasks to the best of your ability.
- Make suitable assumptions where necessary and document them in the project documentation or README.md file.
- Create a GitHub repository and upload the project files, source code, and documentation.
- Ensure that all submitted code and content are original. Do not copy from classmates or other sources.
- Submit the GitHub repository link as instructed and check that the repository is properly organized.
