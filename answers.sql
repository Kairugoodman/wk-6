-- first specify which database you want to use
use salesdb;

/*Write an SQL query to get the firstName, lastName, email, and officeCode of all employees.
Use an INNER JOIN to combine the employees table with the offices table using the officeCode column.*/
-- e and o prefixes represent aliases
SELECT 
    e.firstName, 
    e.lastName, 
    e.email, 
    o.officeCode
FROM employees e
INNER JOIN offices o
    ON e.officeCode = o.officeCode; -- matches rows where the office codes are the same.
    
-- question 2
/* An SQL query to get the productName, productVendor, and productLine from the products table.
Use a LEFT JOIN to combine the products table with the productlines table using the productLine column.*/
-- p and pl are aliases
SELECT -- fetch only the needed columns
    p.productName, 
    p.productVendor, 
    pl.productLine
FROM products p -- start with the products table,the left table
LEFT JOIN productlines pl -- joints the product table with the productlines table
    ON p.productLine = pl.productLine; -- link rows using the common column productLine
    
-- question 3
/*SQL query to retrieve the orderDate, shippedDate, status, and customerNumber for the first 10 orders.
Use a RIGHT JOIN to combine the customers table with the orders table using the customerNumber column.*/
SELECT 
    o.orderDate,
    o.shippedDate,
    o.status,
    o.customerNumber
FROM customers c -- Take all rows from orders Match them to rows in customers where customerNumber is the same.
RIGHT JOIN orders o -- bring in the orders table, keeping all rows from orders.
    ON c.customerNumber = o.customerNumber 
LIMIT 10; -- only show the first 10 rows representing the first 10 orders



