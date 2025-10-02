-- ==============================
-- Question 1 
-- INNER JOIN employees with offices
-- ==============================
SELECT e.firstName, e.lastName, e.email, e.officeCode, o.city, o.country
FROM employees e
INNER JOIN offices o 
    ON e.officeCode = o.officeCode;


-- ==============================
-- Question 2 
-- LEFT JOIN products with productlines
-- ==============================
SELECT p.productName, p.productVendor, p.productLine, pl.textDescription
FROM products p
LEFT JOIN productlines pl 
    ON p.productLine = pl.productLine;


-- ==============================
-- Question 3 
-- RIGHT JOIN customers with orders
-- Limit to first 10 orders
-- ==============================
SELECT TOP 10 o.orderDate, o.shippedDate, o.status, o.customerNumber, c.customerName
FROM customers c
RIGHT JOIN orders o 
    ON c.customerNumber = o.customerNumber;
