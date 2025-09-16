CREATE TABLE Categories (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(25) NOT NULL
);
CREATE TABLE Products (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Cost DECIMAL(10,2) NOT NULL,
    CategoryId INT FOREIGN KEY REFERENCES Categories(Id)
);

CREATE TABLE Colors (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(25) NOT NULL
);

CREATE TABLE ProductColors (
    ProductId INT FOREIGN KEY REFERENCES Products(Id),
    ColorId INT FOREIGN KEY REFERENCES Colors(Id),
);

SELECT 
    p.Name AS ProductName,
    c.Name AS CategoryName,
    col.Name AS ColorName
FROM Products p
INNER JOIN Categories c ON p.CategoryId = c.Id
LEFT JOIN ProductColors pc ON p.Id = pc.ProductId
LEFT JOIN Colors col ON pc.ColorId = col.Id;


CREATE TABLE Roles (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(25) NOT NULL
);

CREATE TABLE Users (
    Id INT PRIMARY KEY IDENTITY,
    Username NVARCHAR(25) NOT NULL,
    Password NVARCHAR(25) NOT NULL,
    RoleId INT FOREIGN KEY REFERENCES Roles(Id)
);
SELECT 
    u.Username,
    r.Name AS RoleName
FROM Users u
 JOIN Roles r ON u.RoleId = r.Id;