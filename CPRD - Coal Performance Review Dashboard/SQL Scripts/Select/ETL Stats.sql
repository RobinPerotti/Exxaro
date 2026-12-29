SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[ETLStatsLog](
	[ETLStatsLogID]		bigint identity(1,1) primary key,
	[ETLName]				nvarchar(255)		null,
	[StartDateTime]		datetime				default getdate(),
	[EndDateTime]			datetime				null,
	[DurationSeconds]		decimal(28,3)		default 0,
	[Status]					nvarchar(50)		not null
) on [PRIMARY]
go


CREATE TABLE [dbo].[ETLStatsDetail](
	[ETLStatsDetailID]	bigint identity(1,1) primary key,
	[ETLStatsLogID]		bigint				not null,
	[ParentTableName]		nvarchar(255)		null,
	[FullTableName]		nvarchar(255)		null,
	[ChildTableName]		nvarchar(255)		null,
	[StartDateTime]		datetime				default getdate(),
	[StartRowCount]		bigint				default 0,
	[RowsDeleted]			bigint				default 0,
	[RowsInserted]			bigint				default 0,
	[RowsUpdated]			bigint				default 0,
	[EndRowCount]			bigint				default 0,
	[HasDate]				bit					default 0,
	[LatestDate]			datetime				null,
	[HasNumeric]			bit					default 0,
	[SumNumeric]			decimal(28,4)		default 0,
	[Status]					nvarchar(50)		not null
) on [PRIMARY]
go
