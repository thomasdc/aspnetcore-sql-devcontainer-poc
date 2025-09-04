-- Create DB and schema
IF DB_ID('SampleDb') IS NULL
BEGIN
  CREATE DATABASE SampleDb;
END
GO

USE SampleDb;
GO

IF OBJECT_ID('dbo.Customers', 'U') IS NULL
BEGIN
  CREATE TABLE dbo.Customers
  (
    Id     INT IDENTITY(1,1) PRIMARY KEY,
    Name   NVARCHAR(100) NOT NULL,
    Email  NVARCHAR(255) NOT NULL
  );
END
GO
