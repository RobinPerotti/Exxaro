set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dbo].[SourceTableList]
create table [dbo].[SourceTableList](
						[SourceTableListID]			bigint identity(1,1) primary key,
						[Module]								nvarchar(50)		not null,
						[SourceSystem]					nvarchar(100)		not null,
						[SourceTableName]				nvarchar(100)		not null,
						[ETLPackage]						nvarchar(255)		null,
						[ETLSchedule]						nvarchar(255)		null,
						[StagingTableName]			nvarchar(100)		null,
						[StagingRowCount]				int							default 0,
						[StoredProcedure]				nvarchar(255)		null,
						[PendingTableName]			nvarchar(100)		null,
						[PendingRowCount]				int							default 0,
						[DestinationTableName]	nvarchar(100)		null,
						[DestinationRowCount]		int							default 0,
						[IsFullLoad]						bit							default 0,
						[IsPartialLoad]					bit							default 0,
						[IsDeltaLoad]						bit							default 0,
						[IsDimension]						bit							default 0,
						[IsFact]								bit							default 0,
						[ApprovedDateTo]				datetime				null,
						[PartialMonths]					int							default 0,
						[PartialDateFrom]				datetime				null,
						[PartialDateTo]					datetime				null,
						[PendingDateFrom]				datetime				null,
						[PendingDateTo]					datetime				null,
						[LastExecuted]					datetime				null,
						[ProcessStatus]					int							default 0,		-- 0 - Not Running, 1 - In Progress, 2 - Failed
						[ProcessID]							bigint					default 0,
						[StepID]								bigint					default 0,
						[LoadDate]							datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_sourcetablelist_unique_sourcetablelistid
on [dbo].[SourceTableList] ([SourceTableListID])

create nonclustered index ncidx_sourcetablelist_module
on [dbo].[SourceTableList] ([Module])

create nonclustered index ncidx_sourcetablelist_sourcesystem
on [dbo].[SourceTableList] ([SourceSystem])

create nonclustered index ncidx_sourcetablelist_sourcetablename
on [dbo].[SourceTableList] ([SourceTableName])

create nonclustered index ncidx_sourcetablelist_stagingtablename
on [dbo].[SourceTableList] ([StagingTableName])

create nonclustered index ncidx_sourcetablelist_destinationtablename
on [dbo].[SourceTableList] ([DestinationTableName])


		 