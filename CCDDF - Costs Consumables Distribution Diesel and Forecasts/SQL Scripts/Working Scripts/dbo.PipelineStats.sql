set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dbo].[PipelineStats]
create table [dbo].[PipelineStats](
	[PipelineStatsID]		bigint identity(1,1) primary key,
	[StatsReference]		nvarchar(100)		null,
	[SourceTable]			nvarchar(255)		null,
	[SourceLatestDate]	datetime				null,
	[SourceRowCount]		bigint				default 0,
	[StagingTable]			nvarchar(255)		null,
	[StagingLatestDate]	datetime				null,
	[StagingStartRows]	bigint				default 0,
	[StagingDelRows]		bigint				default 0,
	[StagingInsRows]		bigint				default 0,
	[StagingEndRows]		bigint				default 0,
	[StgDifLatestDate]	bit					default 0,
	[StgDifRowCount]		bigint				default 0,
	[PendingTable]			nvarchar(255)		null,				 	
	[PendingLatestDate]	datetime				null,				 
	[PendingStartRows]	bigint				default 0,
	[PendingDelRows]		bigint				default 0,
	[PendingInsRows]		bigint				default 0,
	[PendingEndRows]		bigint				default 0,
	[FactTable]				nvarchar(255)		null,				 		
	[FactLatestDate]		datetime				null,				 		
	[FactStartRows]		bigint				default 0,
	[FactDelRows]			bigint				default 0,
	[FactInsRows]			bigint				default 0,
	[FactEndRows]			bigint				default 0,	
	[DestLatestDate]		datetime				null,
	[DestRowCount]			bigint				default 0,		
	[DiffDestDate]			bit					default 0,
	[DiffDesfRowCount]	bigint				default 0,
	[LoadDate]				datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_pipelinestats_unique_pipelinestatsid
on [dbo].[PipelineStats] ([PipelineStatsID])

create nonclustered index ncidx_pipelinestats_statsreference
on [dbo].[PipelineStats] ([StatsReference])

create nonclustered index ncidx_pipelinestats_sourcetable
on [dbo].[PipelineStats] ([SourceTable])

create nonclustered index ncidx_pipelinestats_stagingtable
on [dbo].[PipelineStats] ([StagingTable])	

create nonclustered index ncidx_pipelinestats_pendingtable
on [dbo].[PipelineStats] ([PendingTable])	

create nonclustered index ncidx_pipelinestats_facttable
on [dbo].[PipelineStats] ([FactTable])