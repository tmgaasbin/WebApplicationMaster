IF OBJECT_ID(N'dbo.Users', N'U') IS NULL
BEGIN
	CREATE TABLE dbo.Users
	(
		UserId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
		Username NVARCHAR(100) NOT NULL UNIQUE,
		[Password] NVARCHAR(255) NOT NULL,
		Email NVARCHAR(254) NULL,
		[Type] NVARCHAR(50) NOT NULL,
		FullName NVARCHAR(150) NULL,
		Phone NVARCHAR(20) NULL,
		Age INT NULL,
		City NVARCHAR(100) NULL
	);
END;
GO

IF OBJECT_ID(N'dbo.Customers', N'U') IS NOT NULL
BEGIN
	INSERT INTO dbo.Users (Username, [Password], Email, [Type])
	SELECT c.Username, c.[Password], c.Email, c.[Type]
	FROM dbo.Customers AS c
	WHERE NOT EXISTS
	(
		SELECT 1
		FROM dbo.Users AS u
		WHERE u.Username = c.Username
	);
END;
GO

IF OBJECT_ID(N'dbo.UserProfiles', N'U') IS NULL
BEGIN
	CREATE TABLE dbo.UserProfiles
	(
		UserId INT NOT NULL PRIMARY KEY,
		FullName NVARCHAR(150) NOT NULL,
		Email NVARCHAR(254) NOT NULL,
		Phone NVARCHAR(20) NOT NULL,
		Age INT NOT NULL,
		City NVARCHAR(100) NOT NULL,
		[Role] NVARCHAR(50) NOT NULL,
		CONSTRAINT FK_UserProfiles_Users FOREIGN KEY (UserId)
			REFERENCES dbo.Users(UserId) ON DELETE CASCADE
	);
END;
GO
