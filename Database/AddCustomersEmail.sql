IF COL_LENGTH(N'dbo.Customers', N'Email') IS NULL
BEGIN
	ALTER TABLE dbo.Customers
		ADD Email NVARCHAR(254) NULL;
END;
GO
