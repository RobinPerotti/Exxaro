set ansi_nulls on
go

set quoted_identifier on
go
--drop table if exists [dbo].[ETLStats]
create table [dbo].[ETLStats](
					   [ETLStatsID]		         bigint identity(1,1) primary key,
                  [PackageName]              nvarchar(255)     null,
                  [ExecutionDate]            datetime          default getdate(),
                  [Reference]                nvarchar(50)      not null,
						[SourceTableName]				nvarchar(255)		not null,
                  [LastTranDate]             datetime          null,
                  [SourceRowCount]				int					default 0,
						[StagingRowCount]				int					default 0,
						[PendingRowCount]				int					default 0,
						[DestinationRowCount]		int					default 0,
                  [LoadType]						int					default 0,	--	0 - Not Set, 1 - Full Load, 2 - PartialLoad, 3 - Incrementa
						[NoOfMonths]					int					default 0,	--	Number of Months to be Replaced On Partial Load.
						[LoadDate]						datetime				default getdate(),
						) on [PRIMARY]
go

create unique index idx_etlstats_unique_etlstatsid
	on [dbo].[ETLStats] ([ETLStatsID])

create nonclustered index ncidx_etlstats_sourcetablename
	on [dbo].[ETLStats] ([SourceTableName])