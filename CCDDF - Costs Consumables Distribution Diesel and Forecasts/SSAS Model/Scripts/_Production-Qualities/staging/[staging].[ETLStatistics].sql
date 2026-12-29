set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[ETLStatistics](
	[ETLStatsID]					bigint			identity(1,1)	primary key,
	[ExecutionDate]				datetime			default getdate(),
	[ETLReference]					nvarchar(255)	not null,
	[SourceTableName]				nvarchar(255)	not null,
	[SourceLastDate]				datetime			null,
	[SourceFinalRowCount]		bigint			default 0,
	[StagingTableName]			nvarchar(255)	null,
	[StagingLastdate]				datetime			null,
	[StagingStartRowCount]		bigint			default 0,
	[StagingDeleteRowCount]		bigint			default 0,
	[StagingInsertRowCount]		bigint			default 0,
	[StagingFinalRowCount]		bigint			default 0,
	[SourceToStagingDiff]		bigint			default 0,
	[PendingTableName]			nvarchar(255)	null,
	[PendingLastDate]				datetime			null,
	[PendingStartRowCount]		bigint			default 0,
	[PendingDeleteRowCount]		bigint			default 0,
	[PendingInsertRowCount]		bigint			default 0,
	[PendingFinalRowCount]		bigint			default 0,
	[FactTableName]				nvarchar(255)	null,
	[FactLastdate]					datetime			null,
	[FactStartRowCount]			bigint			default 0,
	[FactDeleteRowCount]			bigint			default 0,
	[FactInsertRowCount]			bigint			default 0,
	[FactFinalRowCount]			bigint			default 0,
	[MergedLastDate]				datetime			null,	
	[MergedFinalRowCount]		bigint			default 0,
	[SourceToMeregedDiff]		bigint			default 0,
	[StagingT0MeregedDiff]		bigint			default 0,
	[LoadType]						int				default 0,
	[NoOfMonths]					int				default 0,
	[DeleteAfterDate]				datetime			null,
	[PendingAfterDate]			datetime			null,
	[SourceLoadStatus]			int				default 0,			-- 0 = Not Running, 1 = In Progress, 2 = Delete/Truncate Complete, 3 = Fetching Data from Original Sy-- 0 = Not Running, 1 = In Progress, 2 = Delete/Truncate Complete, 3 = Fetching Data from Staging, 4 = Completed with Errors, -1 = Completed Next Process to Beginsetem, 4 = Completed with Errors, -1 = Completed Next Process to Begin
	[StagingLoadStatus]			int				default 0,			-- 0 = Not Running, 1 = In Progress, 2 = Delete/Truncate Complete, 3 = Fetching Data from Source, 4 = Completed with Errors, -1 = Completed Next Process to Begin
	[PendingLoadStatus]			int				default 0,			-- 0 = Not Running, 1 = In Progress, 2 = Delete/Truncate Complete, 3 = Fetching Data from Staging, 4 = Completed with Errors, -1 = Completed Next Process to Begin
	[FactLoadStatus]				int				default 0,			-- 0 = Not Running, 1 = In Progress, 2 = Delete/Truncate Complete, 3 = Fetching Data from Staging, 4 = Completed with Errors, -1 = Completed Next Process to Begin
	[ETLProcessStage]				int				default 0,			-- 0 = Not Started, 1 = Source Load Complete, 2 = Staging Load Complete. 3 = Pending Load Complete. 4 = Fact Load Complete
	[ProcessLogID]					bigint			null,					-- Link to Process Details
	[LoadDate]						datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_etlstatistics_unique_etlstatsid 
on [staging].[ETLStatistics] ([ETLStatsID])

create nonclustered index incx_etlstatistics_etlreference
on [staging].[ETLStatistics] ([ETLReference])

create nonclustered index incx_etlstatistics_sourcetablename
on [staging].[ETLStatistics] ([SourceTableName])

create nonclustered index incx_etlstatistics_stagingtablename
on [staging].[ETLStatistics] ([StagingTableName])

create nonclustered index incx_etlstatistics_pendingtablename
on [staging].[ETLStatistics] ([PendingTableName])

create nonclustered index incx_etlstatistics_facttablename
on [staging].[ETLStatistics] ([FactTableName])

