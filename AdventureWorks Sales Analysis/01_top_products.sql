/* ====================================
   Q1: Top 10 products by total revenue
   ====================================*/

USE AdventureWorks2025;

SELECT TOP (10)
    p.ProductID,
    p.Name AS ProductName,
    SUM(sod.LineTotal) AS TotalRevenue,
    SUM(sod.OrderQty) AS UnitSold
FROM Sales.SalesOrderDetail AS sod
    JOIN Production.Product AS p
    ON sod.ProductID = p.ProductID
GROUP BY p.ProductID, p.Name
ORDER BY TotalRevenue DESC;