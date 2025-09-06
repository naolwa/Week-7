-- Question 1: Achieving 1NF
-- Transform ProductDetail table to 1NF (each row = one product per order)
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(50)
);

-- Insert transformed data
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES (101, 'John Doe', 'Laptop');
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES (101, 'John Doe', 'Mouse');
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES (102, 'Jane Smith', 'Tablet');
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES (102, 'Jane Smith', 'Keyboard');
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES (102, 'Jane Smith', 'Mouse');
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES (103, 'Emily Clark', 'Phone');

-- Question 2: Achieving 2NF
-- Remove partial dependency by separating Customer info from OrderDetails

-- Table for Orders (OrderID, CustomerName)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Table for OrderDetails (OrderID, Product, Quantity)
CREATE TABLE OrderDetails_2NF (
    OrderID INT,
    Product VARCHAR(50),
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Insert normalized data
INSERT INTO Orders (OrderID, CustomerName) VALUES (101, 'John Doe');
INSERT INTO Orders (OrderID, CustomerName) VALUES (102, 'Jane Smith');
INSERT INTO Orders (OrderID, CustomerName) VALUES (103, 'Emily Clark');

INSERT INTO OrderDetails_2NF (OrderID, Product, Quantity) VALUES (101, 'Laptop', 2);
INSERT INTO OrderDetails_2NF (OrderID, Product, Quantity) VALUES (101, 'Mouse', 1);
INSERT INTO OrderDetails_2NF (OrderID, Product, Quantity) VALUES (102, 'Tablet', 3);
INSERT INTO OrderDetails_2NF (OrderID, Product, Quantity) VALUES (102, 'Keyboard', 1);
INSERT INTO OrderDetails_2NF (OrderID, Product, Quantity) VALUES (102, 'Mouse', 2);
INSERT INTO OrderDetails_2NF (OrderID, Product, Quantity) VALUES