
set ansi_nulls on
go

set quoted_identifier on
go

create table [dbo].[SourceTables](
	[SourceTablesID]			bigint identity(1,1) primary key,
	[ParentGroup]				nvarchar(100)		null,
	[Child]						nvarchar(100)		null,
	[Node]						nvarchar(100)		null,
	[Function]					nvarchar(100)		null,
	[SourceSystem]				nvarchar(255)		null,
	[SourceServerName]		nvarchar(255)		null,
	[SourceSQLInstance]		nvarchar(255)		null,
	[SourceSchema]				nvarchar(255)		null,
	[SourceTableName]			nvarchar(255)		null,
	[SourceDateColumn]		nvarchar(255)		null,
	[SourceLastDate]			datetime				null,
	[SourceEndRowCount]		bigint				default 0,
	[StagingSQLInstance]		nvarchar(255)		null,
	[StagingSchema]			nvarchar(255)		null,
	[StagingTableName]		nvarchar(255)		null,	
	[StagingDateColumn]		nvarchar(255)		null,
	[StagingLastDate]			datetime				null,
	[StagingStartRowCount]	bigint				default 0,
	[StagingDeleteRowCount]	bigint				default 0,
	[StagingInsertRowCount]	bigint				default 0,
	[StagingEndRowCount]		bigint				default 0,
	[SourceToStagingDiff]	bigint				default 0,
	[PendingSQLInstance]		nvarchar(255)		null,
	[PendingSchema]			nvarchar(255)		null,
	[PendingTableName]		nvarchar(255)		null,	
	[PendingDateColumn]		nvarchar(255)		null,
	[PendingLastDate]			datetime				null,
	[PendingStartRowCount]	bigint				default 0,
	[PendingDeleteRowCount]	bigint				default 0,
	[PendingInsertRowCount]	bigint				default 0,
	[PendingUpdateRowCount]	bigint				default 0,
	[PendingSQLInstance]		nvarchar(255)		null,
	[FactSQLInstance]		nvarchar(255)		null,	
	[FactSchema]				varchar(255)			null,
	[FactTableName]			varchar(255)			null,	
	[FactDateColumn]			varchar(255)			null,
	[FactLastDate]				atetime					null,
	[FactStartRowCount]		igint					default 0,
	[FactDeleteRowCount]		igint					default 0,
	[FactInsertRowCount]		igint					default 0,
	[FactUpdateRowCount]		igint					default 0,  
	[Fact
	SourceToStagingDiff]		igint					default 0,
	[StagingSQLInstance]		nvarchar(255)		null,
	[StagingSchema]			nvarchar(255)		null,
	[StagingTableName]		nvarchar(255)		null,	
	[StagingDateColumn]		nvarchar(255)		null,
	[StagingLastDate]			datetime				null,
	[StagingStartRowCount]	bigint				default 0,
	[StagingDeleteRowCount]	bigint				default 0,
	[StagingInsertRowCount]	bigint				default 0,
	[StagingUpdateRowCount]	bigint				default 0,
	[StagingEndRowCount]		bigint				default 0,
	[SourceToStagingDiff]	bigint				default 0,





	
	
	
	
	
	
	
	[tance]		nvarchar(255)		null,
	[]			nvarchar(255)		null,
	[ame]		nvarchar(255)		null,	
	[lumn]		nvarchar(255)		null,
	[te]			datetime				null,
	[owCount]	bigint				default 0,
	[RowCount]	bigint				default 0,
	[RowCount]	bigint				default 0,
	[Count]		bigint				default 0,
	[ngDiff]	bigint				default 0,

















	
	
	[StagingRowCount]			bigint				default 0,
	[PendingSchema]			nvarchar(100)		null,
	[PendingTableName]		nvarchar(100)		null,
	[PendingDateColumn]		nvarchar(100)		null,
	[PendingRowCount]			int					null,
	[DestinationSchema]		nvarchar(100)		null,
	[DestinationTableName]	nvarchar(100)		null,
	[DestinationDateColumn] nvarchar(100)		null,
	[FactRowCount]				int					null,
	[LoadType]					int					null,
	[IsDim]						bit					null,
	[IsFact]						bit					null,
	[IsStatic]					bit					null,
	[NoOfMonths]				int					null,
	[ReloadFromDate]			datetime				null,
	[ReloadToDate]				datetime				null,
	[PendingFromDate]			datetime				null,
	[PendingToDate]			datetime				null,
	[LoadDate]					datetime				null,
) ON [PRIMARY]
GO
