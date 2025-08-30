

 -- 1.	Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal).
CREATE TABLE Employees(
 ID INT NOT NULL ,
Name varchar(50) NOT NULL ,
Salary decimal(8,2)NOT NULL,
 );

--2.	Add a new column named "Department" to the "Employees" table with data type varchar(50). 
ALTER TABLE Employees
ADD  Department varchar(50) NOT NULL

--3.	Remove the "Salary" column from the "Employees" table.

ALTER TABLE Employees
DROP COLUMN  Salary

--4.	Rename the "Department" column in the "Employees" table to "DeptName".

EXEC sp_rename 'Employees.Department','DeptName'

--5.	Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).
CREATE TABLE Projects(
ProjectID INT IDENTITY PRIMARY KEY ,
ProjectName VARCHAR(50) NOT NULL
);

--6.	Add a primary key constraint to the "Employees" table for the "ID" column.
ALTER TABLE Employees
ADD  PRIMARY KEY  (ID)

--7.	Add a unique constraint to the "Name" column in the "Employees" table.
ALTER TABLE Employees
ADD  UNIQUE  (Name)

--8.	Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).
CREATE TABLE Customers(
CustomerID INT IDENTITY PRIMARY KEY ,
FirstName VARCHAR(50) NOT NULL,
LastName VARCHAR(50) NOT NULL,
Email VARCHAR(50) NOT NULL,
Status VARCHAR(50) NOT NULL
);

--9.	Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.
ALTER TABLE Customers
ADD  UNIQUE  (FirstName,LastName)

--10.	Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).
CREATE TABLE Orders(
OrderID INT IDENTITY PRIMARY KEY ,
CustomerID INT REFERENCES Customers(CustomerID),
OrderDate DATETIME2 NOT NULL,
TotalAmount DECIMAL(8,2)

);

--11.	Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero.
ALTER TABLE Orders
ADD CHECK( TotalAmount>0)

--12.	Create a schema named "Sales" and move the "Orders" table into this schema.
GO
CREATE  SCHEMA Sales
GO

ALTER SCHEMA Sales
TRANSFER  dbo.Orders 

--13.	Rename the "Orders" table to "SalesOrders."
EXEC sp_rename 'Sales.Orders','SalesOrders'