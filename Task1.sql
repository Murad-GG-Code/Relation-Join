CREATE DATABASE Restaurant;

CREATE TABLE Categories (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50) NOT NULL
);

CREATE TABLE Meals (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50) NOT NULL,
    CategoryId INT, 
    FOREIGN KEY (CategoryId) REFERENCES Categories(Id) 
);


INSERT INTO Categories VALUES 
('Şorbalar'), 
('Kabablar'), 
('Salatlar'), 
('Dəniz Məhsulları');


INSERT INTO Meals VALUES 
('Mərcimək', 1),
('Toyuq Şorbası', 1),
('Tikə Kabab', 2),
('Çoban Salatı', 3),
('Pizza', NULL),       
('Burger', NULL);     

SELECT m.Name AS Yemək, c.Name AS Kateqoriya FROM Meals m INNER JOIN Categories c ON m.CategoryId = c.Id;
SELECT m.Name AS Yemək, c.Name AS Kateqoriya FROM Meals m LEFT JOIN Categories c ON m.CategoryId = c.Id;
SELECT m.Name AS Yemək, c.Name AS Kateqoriya FROM Meals m RIGHT JOIN Categories c ON m.CategoryId = c.Id;
SELECT m.Name AS Yemək FROM Meals m LEFT JOIN Categories c ON m.CategoryId = c.Id WHERE c.Id IS NULL;
SELECT c.Name AS Kateqoriya FROM Meals m RIGHT JOIN Categories c ON m.CategoryId = c.Id WHERE m.Id IS NULL;
SELECT m.Name AS Yemək, c.Name AS Kateqoriya FROM Meals m FULL OUTER JOIN Categories c ON m.CategoryId = c.Id;