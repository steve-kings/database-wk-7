-- ===============================================
-- WEEK 7: Database Normalization
-- Student: Stephen
-- ===============================================

USE salesDB;

-- ===============================================
-- ASSIGNMENT QUESTIONS
-- ===============================================

-- Question 1: Achieving 1NF (First Normal Form)
-- Original table violates 1NF due to multiple values in Products column
-- Solution: Create separate rows for each product

-- First, create the original non-normalized table for demonstration
CREATE TABLE ProductDetail (
    OrderID INT,
    CustomerName VARCHAR(100),
    Products VARCHAR(200)
);

-- Insert the sample data with Kenyan names
INSERT INTO ProductDetail VALUES
(101, 'Wanjiku Kamau', 'Laptop, Mouse'),
(102, 'Otieno Mwangi', 'Tablet, Keyboard, Mouse'),
(103, 'Akinyi Njeri', 'Phone');

-- Transform to 1NF: Each row represents a single product for an order
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100)
);

-- Insert normalized data (1NF compliance)
INSERT INTO ProductDetail_1NF VALUES
(101, 'Wanjiku Kamau', 'Laptop'),
(101, 'Wanjiku Kamau', 'Mouse'),
(102, 'Otieno Mwangi', 'Tablet'),
(102, 'Otieno Mwangi', 'Keyboard'),
(102, 'Otieno Mwangi', 'Mouse'),
(103, 'Akinyi Njeri', 'Phone');

-- View the 1NF result
SELECT * FROM ProductDetail_1NF ORDER BY OrderID, Product;

-- Question 2: Achieving 2NF (Second Normal Form)
-- Original table has partial dependency: CustomerName depends only on OrderID

-- First, create the 1NF table with sample data using Kenyan names
CREATE TABLE OrderDetails_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100),
    Quantity INT
);

-- Insert sample data
INSERT INTO OrderDetails_1NF VALUES
(101, 'Kipchoge Rotich', 'Laptop', 2),
(101, 'Kipchoge Rotich', 'Mouse', 1),
(102, 'Nyambura Wanjiru', 'Tablet', 3),
(102, 'Nyambura Wanjiru', 'Keyboard', 1),
(102, 'Nyambura Wanjiru', 'Mouse', 2),
(103, 'Muthoni Kariuki', 'Phone', 1);

-- Transform to 2NF: Separate into two tables to remove partial dependencies

-- Table 1: Orders (OrderID -> CustomerName)
CREATE TABLE Orders_2NF (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Insert unique order-customer combinations
INSERT INTO Orders_2NF VALUES
(101, 'Kipchoge Rotich'),
(102, 'Nyambura Wanjiru'),
(103, 'Muthoni Kariuki');

-- Table 2: OrderItems (OrderID + Product -> Quantity)
CREATE TABLE OrderItems_2NF (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product)
);

-- Insert order item details
INSERT INTO OrderItems_2NF VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- View the 2NF result with JOIN to reconstruct original data
SELECT 
    o.OrderID,
    o.CustomerName,
    oi.Product,
    oi.Quantity
FROM Orders_2NF o
INNER JOIN OrderItems_2NF oi ON o.OrderID = oi.OrderID
ORDER BY o.OrderID, oi.Product;

-- ===============================================
-- ADDITIONAL NORMALIZATION EXAMPLES
-- ===============================================

-- Example: 3NF (Third Normal Form) preparation
-- Remove transitive dependencies

-- Table for customer details (if needed for 3NF)
CREATE TABLE Customers_3NF (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    CustomerCity VARCHAR(100),
    CustomerCounty VARCHAR(100)
);

-- Insert Kenyan customer data
INSERT INTO Customers_3NF VALUES
(1, 'Wanjiku Kamau', 'Nairobi', 'Nairobi'),
(2, 'Otieno Mwangi', 'Kisumu', 'Kisumu'),
(3, 'Akinyi Njeri', 'Mombasa', 'Mombasa'),
(4, 'Kipchoge Rotich', 'Eldoret', 'Uasin Gishu'),
(5, 'Nyambura Wanjiru', 'Nakuru', 'Nakuru'),
(6, 'Muthoni Kariuki', 'Thika', 'Kiambu');

-- Example: Product normalization
CREATE TABLE Products_Normalized (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    ProductCategory VARCHAR(50),
    UnitPrice DECIMAL(10,2)
);

-- Insert product data
INSERT INTO Products_Normalized VALUES
(1, 'Laptop', 'Electronics', 45000.00),
(2, 'Mouse', 'Electronics', 1500.00),
(3, 'Tablet', 'Electronics', 25000.00),
(4, 'Keyboard', 'Electronics', 3000.00),
(5, 'Phone', 'Electronics', 35000.00);

-- Cleanup demonstration tables (optional)
-- DROP TABLE ProductDetail;
-- DROP TABLE ProductDetail_1NF;
-- DROP TABLE OrderDetails_1NF;
-- DROP TABLE Orders_2NF;
-- DROP TABLE OrderItems_2NF;
-- DROP TABLE Customers_3NF;
-- DROP TABLE Products_Normalized;

-- ===============================================
-- ASSIGNMENT COMPLETED BY: Stephen
-- ===============================================