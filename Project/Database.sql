-- Xoá database nếu đã tồn tại
DROP DATABASE IF EXISTS SEE505_SaleManagement;
GO

-- Tạo mới database
CREATE DATABASE SEE505_SaleManagement;
GO

-- Sử dụng database mới tạo
USE SEE505_SaleManagement;
GO

-- 1. Customers
CREATE TABLE Customers (
    ID INT PRIMARY KEY IDENTITY,
    CustomerName NVARCHAR(100),
    CustomerPhone NVARCHAR(20),
    CustomerAddress NVARCHAR(200),
    CustomerEmail NVARCHAR(100)
);

-- 2. Employees
CREATE TABLE Employees (
    ID INT PRIMARY KEY IDENTITY,
    EmpName NVARCHAR(100),
    EmpPhone NVARCHAR(20),
    EmpAddress NVARCHAR(200),
    EmpUsername NVARCHAR(50),
    EmpPassword NVARCHAR(50)
	Role INT DEFAULT 0;
);


-- 3. Categories
CREATE TABLE Categories (
    ID INT PRIMARY KEY IDENTITY,
    CategoryName NVARCHAR(100)
);

-- 4. Manufacturers
CREATE TABLE Manufacturers (
    ID INT PRIMARY KEY IDENTITY,
    ManufacturerName NVARCHAR(100),
    ManufacturerPhone NVARCHAR(20),
    ManufacturerAddress NVARCHAR(200)
);

-- 5. Products
CREATE TABLE Products (
    ID INT PRIMARY KEY IDENTITY,
    ProductName NVARCHAR(100),
    Price DECIMAL(18, 2),
    Unit NVARCHAR(50),
    ProductImage NVARCHAR(200),
    CategoryID INT,
    ManufacturerID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(ID),
    FOREIGN KEY (ManufacturerID) REFERENCES Manufacturers(ID)
);

-- 6. Stock
CREATE TABLE Stock (
    ID INT PRIMARY KEY IDENTITY,
    ProductID INT,
    QuantityAvailable INT,
    QuantityReserved INT,
    FOREIGN KEY (ProductID) REFERENCES Products(ID)
);

-- 7. Orders
CREATE TABLE Orders (
    ID INT PRIMARY KEY IDENTITY,
    OrderDate DATE,
    CustomerID INT,
    EmployeeID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(ID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(ID)
);

-- 8. Order_Details
CREATE TABLE Order_Details (
    ID INT PRIMARY KEY IDENTITY,
    Quantity INT,
    Price DECIMAL(18, 2),
    OrderID INT,
    ProductID INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(ID),
    FOREIGN KEY (ProductID) REFERENCES Products(ID)
);

-- 9. Receipts
CREATE TABLE Receipts (
    ID INT PRIMARY KEY IDENTITY,
    Date DATE,
    Amount DECIMAL(18, 2),
    OrderID INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(ID)
);

-- 10. PurchaseOrders (CẬP NHẬT: bỏ Supplier, thêm ManufacturerID)
CREATE TABLE PurchaseOrders (
    ID INT PRIMARY KEY IDENTITY,
    OrderDate DATE,
    ManufacturerID INT,
    FOREIGN KEY (ManufacturerID) REFERENCES Manufacturers(ID)
);

-- 11. PurchaseOrderDetails
CREATE TABLE PurchaseOrderDetails (
    ID INT PRIMARY KEY IDENTITY,
    Quantity INT,
    Price DECIMAL(18, 2),
    PurchaseOrderID INT,
    ProductID INT,
    FOREIGN KEY (PurchaseOrderID) REFERENCES PurchaseOrders(ID),
    FOREIGN KEY (ProductID) REFERENCES Products(ID)
);
