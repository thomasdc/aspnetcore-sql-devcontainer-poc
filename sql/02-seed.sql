USE SampleDb;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Customers)
BEGIN
  INSERT INTO dbo.Customers (Name, Email) VALUES
    (N'Ada Lovelace', N'ada@example.com'),
    (N'Grace Hopper', N'grace@example.com'),
    (N'Donald Knuth', N'don@example.com');
END
GO
