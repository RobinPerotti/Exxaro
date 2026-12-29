set ansi_nulls on
go

set quoted_identifier on
go
--drop table if exists [dbo].[ETLStatsDetail]
create table [dbo].[ETLStatsDetail](
					   [ETLStatsDetailID]		   bigint identity(1,1) primary key,
                  [PackageName]              nvarchar(255)     null,
                  [ExecutionDate]            datetime          default getdate(),
                  [Reference]                nvarchar(50)      not null,
						[SourceTable]					nvarchar(255)		not null,
						[SourceTableRowCount]		bigint				default 0,
						[AffectedTableFullName]		nvarchar(255)		not null,
                  [LoadType]						int					default 0,	--	0 - Not Set, 1 - Full Load, 2 - PartialLoad, 3 - Incrementa
						[NoOfMonths]					int					default 0,	--	Number of Months to be Replaced On Partial Load.
						[ReloadFromDate]				datetime				not null,
						[ReloadToDate]					datetime				not null,
						[StartRowCount]				bigint				not null,
						[CountRowsDeleted]			bigint				not null,
						[CountyRowsReInserted]		bigint				not null,
						[CalculatedRowCount]			bigint				not null,
						[EndRowCount]					bigint				not null,
						[LastTranDate_AtStart]     datetime          null,
						[LastTranDate_AtEmd]			datetime          null,
						[LastUpdated]					datetime				default getdate(),
						) on [PRIMARY]
go

create unique index idx_etlstatsdetail_unique_etlstatsdetailid
	on [dbo].[ETLStatsDetail] ([ETLStatsDetailID])

create nonclustered index ncidx_etlstatsdetail_packagename
	on [dbo].[ETLStatsDetail] ([PackageName])

create nonclustered index ncidx_etlstatsdetail_sourcetable
	on [dbo].[ETLStatsDetail] ([SourceTable])

create nonclustered index ncidx_etlstatsdetail_affectedtablefullname
	on [dbo].[ETLStatsDetail] ([AffectedTableFullName])

