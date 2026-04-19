CREATE TABLE Users (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    password VARCHAR(255),
    address VARCHAR(255)
);

CREATE TABLE Products (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    price DECIMAL(10, 2),
    description TEXT,
    image_url VARCHAR(255)
);

CREATE TABLE Orders (
    id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    total DECIMAL(10, 2),
    FOREIGN KEY (user_id) REFERENCES Users(id)
);

CREATE TABLE Order_items (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(id),
    FOREIGN KEY (product_id) REFERENCES Products(id)
);

CREATE TABLE Payments (
    id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    amount DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES Orders(id)
);

INSERT INTO Users (id, name, email, password, address)
VALUES (1, 'John Doe', 'john@example.com', 'password123', '123 Main St');

INSERT INTO Products (id, name, price, description, image_url)
VALUES (1, 'Product A', 19.99, 'This is product A', 'https://example.com/image1.jpg'),
       (2, 'Product B', 9.99, 'This is product B', 'https://example.com/image2.jpg'),
       (3, 'Product C', 29.99, 'This is product C', 'https://example.com/image3.jpg');

INSERT INTO Orders (id, user_id, order_date, total)
VALUES (1, 1, '2022-01-01', 19.99),
       (2, 1, '2022-01-15', 9.99),
       (3, 1, '2022-02-01', 29.99);

INSERT INTO Order_items (id, order_id, product_id, quantity)
VALUES (1, 1, 1, 1),
       (2, 2, 2, 1),
       (3, 3, 3, 1);

INSERT INTO Payments (id, order_id, payment_date, amount)
VALUES (1, 1, '2022-01-01', 19.99),
       (2, 2, '2022-01-15', 9.99),
       (3, 3, '2022-02-01', 29.99);

SELECT * FROM Users;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_items;
SELECT * FROM Payments;

SELECT Users.name, Products.name, Orders.order_date, Order_items.quantity, Payments.amount
FROM Users
JOIN Orders ON Users.id = Orders.user_id
JOIN Order_items ON Orders.id = Order_items.order_id
JOIN Products ON Order_items.product_id = Products.id
JOIN Payments ON Orders.id = Payments.order_id;

SELECT SUM(Payments.amount) AS Total_Amount
FROM Payments;

SELECT Products.name, COUNT(Order_items.product_id) AS Quantity_Sold
FROM Products
JOIN Order_items ON Products.id = Order_items.product_id
GROUP BY Products.name;

SELECT Users.name, COUNT(Orders.id) AS Number_of_Orders
FROM Users
JOIN Orders ON Users.id = Orders.user_id
GROUP BY Users.name;

SELECT Products.name, SUM(Order_items.quantity) AS Total_Quantity
FROM Products
JOIN Order_items ON Products.id = Order_items.product_id
GROUP BY Products.name;