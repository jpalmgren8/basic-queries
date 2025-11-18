-- 1. What is the name of the table that holds the items Northwind sells?

-- products

-- 2. Write a query to list the product id, product name, and unit price of every 
-- product. 

SELECT ProductID, ProductName, UnitPrice FROM northwind.products;

-- 3. Write a query to list the product id, product name, and unit price of every 
-- product.  Except this time, order then in ascending order by price. 

SELECT ProductID, ProductName, UnitPrice FROM northwind.products ORDER BY UnitPrice ASC;

-- 4. What are the products that we carry where the unit price is $7.50 or less?   

SELECT ProductID, ProductName, UnitPrice FROM northwind.products WHERE UnitPrice < 7.50 ORDER BY UnitPrice ASC;

-- Geitost, Guaran Fantstica, Konbu, Filo Mix, Tourtire

-- 5. What are the products that we carry where we have at least 100 units on 
-- hand?  Order them in descending order by price.  

SELECT ProductID, ProductName, UnitPrice, UnitsInStock FROM northwind.products WHERE UnitsInStock >= 100 ORDER BY UnitPrice DESC;

-- 6. What are the products that we carry where we have at least 100 units on 
-- hand?  Order them in descending order by price.   If two or more have the 
-- same price, list those in ascending order by product name. 

SELECT ProductID, ProductName, UnitPrice, UnitsInStock FROM northwind.products WHERE UnitsInStock >= 100 ORDER BY UnitPrice DESC, ProductName ASC;

-- 7. What are the products that we carry where we have no units on hand, but 1 
-- or more units of them on backorder?  Order them by product name. 

SELECT ProductID, ProductName, UnitsInStock, UnitsOnOrder FROM northwind.products WHERE UnitsInStock = 0 AND UnitsOnOrder >= 1 ORDER BY ProductName;

-- 8. What is the name of the table that holds the types (categories) of the items 
-- Northwind sells?

-- categories
 
-- 9. Write a query that lists all of the columns and all the rows of the categories 
-- table?  What is the category id of seafood? 

SELECT * FROM northwind.categories;

-- Seafood's category ID is 8.

-- 10. Examine the Products table.  How does it identify the type (category) of 
-- each item sold?  Write a query to list all of the seafood items we carry. 

-- The products table identifies the type of category based on CategoryID much like the category table.
-- They share the column type in both tables. 

SELECT ProductId, ProductName, CategoryID FROM northwind.products WHERE CategoryID = 8;

-- 11. What are the first and last names of all of the Northwind employees? 

SELECT LastName, FirstName FROM northwind.employees;

-- 12. What employees have "manager" in their titles? 

SELECT LastName, FirstName, Title FROM northwind.employees WHERE Title LIKE "%manager%";

-- 13. List the distinct job titles in employees. 

SELECT DISTINCT Title FROM northwind.employees;

-- 14. What employees have a salary that is between $200 0 and $2500? 

SELECT LastName, FirstName, Salary FROM northwind.employees WHERE Salary BETWEEN 200 AND 2500;

-- 15. List all the information about all of Northwind's suppliers. 

SELECT * FROM northwind.suppliers;

-- 16. Examine the Products table.  How do you know what supplier supplies 
-- each product?  Write a query to list all the items that  "Tokyo Traders" 
-- supplies to Northwind

-- Both suppliers and products tables have a shared column of SupplierID. Tokyo Traders is 4. 

SELECT ProductID, ProductName, SupplierID FROM northwind.products WHERE SupplierID = 4;
