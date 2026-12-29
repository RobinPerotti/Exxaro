
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dim].[ProductKPI](
	[ProductID]			bigint IDENTITY(1,1) primary key,
	[Product]			nvarchar(20)	NULL,
	[Description]		nvarchar(255)	NULL,
	[ProductDisplay]	nvarchar(255)	NULL,
	[LoadDate]			datetime			NULL,
) ON [PRIMARY]
GO

ALTER TABLE [dim].[ProductKPI] ADD  DEFAULT (getdate()) FOR [LoadDate]
GO


