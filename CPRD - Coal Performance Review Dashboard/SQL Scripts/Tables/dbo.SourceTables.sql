set ansi_nulls on
go

set quoted_identifier on
go

create table [dbo].[SourceTables](
	[SourceTablesID]			bigint identity(1,1) primary key,
	[ProcessGroup]				nvarchar(100)		not null,
	[Process]					nvarchar(100)		not null,
	[ExtractTransformLoad]	nvarchar(50)		null,
	[PackageName]				nvarchar(100)		null,
	[SourceSystem]				nvarchar(100)		null,
	[SourceServer]				nvarchar(max)		null,
	[SourceSchema]				nvarchar(100)		null,
	[SourceTableName]			nvarchar(100)		not null,
	[StagingSchema]			nvarchar(100)		null,
	[StagingTableName]		nvarchar(100)		null,
	[StagingDateColumn]		nvarchar(100)		null,
	[PendingSchema]			nvarchar(100)		null,
	[PendingTableName]		nvarchar(100)		null,
	[PendingDateColumn]		nvarchar(100)		null,
	[Fact/DimSchema]			nvarchar(100)		null,
	[Fact/DimTableName]		nvarchar(100)		null,
	[Fact/DimDateColumn]		nvarchar(100)		null,
	[LoadType]					int					null,
	[NoOfMonths]				int					null,
	[FromDate]					datetime				null,
	[IsDim]						bit					null,
	[IsFact]						bit					null,
	[ProcessStatus]			int					null,
	[ProcessLogID]				bigint				null,
	[ProcessLogStepID]		bigint				null,
	[WatermarkColumnName]	nvarchar(255)		null,
	[WatermarkColumnType]	nvarchar(255)		null,
	[Watermark]					nvarchar(max)		null,
	[LoadDateTime]				datetime				default getdate(),
) on [PRIMARY]
go


create unique nonclustered index idx_sourcetables_unique_sourcetablesid
	on [dbo].[SourceTables]	([SourceTablesID])

create nonclustered index  incx_sourcetables_extracttransformload 
	on [dbo].[SourceTables]	([ExtractTransformLoad])

create nonclustered index  incx_sourcetables_packagename
	on [dbo].[SourceTables]	([PackageName])

create nonclustered index  incx_sourcetables_process
	on [dbo].[SourceTables]	([Process])

create nonclustered index  incx_sourcetables_processgroup 
	on [dbo].[SourceTables]	([ProcessGroup])

create nonclustered index  incx_sourcetables_sourcetablename 
	on [dbo].[SourceTables]	([SourceTableName])

create nonclustered index  incx_sourcetables_stagingtablename 
	on [dbo].[SourceTables]	([StagingTableName])


