set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[PipelineStats]
create table [staging].[PipelineStats](
	[PipelineStatsID]		bigint identity(1,1) primary key,
	[StatsReference]		nvarchar(100)		null,
	[SourceTable]			nvarchar(255)		null,
	[SourceLatestDate]	datetime				null,
	[SourceSumAmount]		decimal(28,2)		default 0,
	[SourceRowCount]		bigint				default 0,
	[StagingTable]			nvarchar(255)		null,
	[StagingLatestDate]	datetime				null,
	[StagingSumAmount]	decimal(28,2)		default 0,
	[StagingStartRows]	bigint				default 0,
	[StagingDelRows]		bigint				default 0,
	[StagingInsRows]		bigint				default 0,
	[StagingEndRows]		bigint				default 0,
	[StgDifLatestDate]	bit					default 0,
	[StgDifSumAmount]		decimal(28,2)		default 0,
	[StgDifRowCount]		bigint				default 0,
	[PendingTable]			nvarchar(255)		null,
	[PendingLatestDate]	datetime				null,
	[PendingSumAmount]	decimal(28,2)		default 0,
	[PendingRowCount]		bigint				default 0,
	[FactTable]				nvarchar(255)		null,
	[FactLatestDate]		datetime				null,
	[FactSumAmount]		decimal(28,2)		default 0,
	[FactRowCount]			bigint				default 0,	
	[DestLatestDate]		datetime				null,
	[DestSumAmount]		decimal(28,2)		default 0,
	[DestRowCount]			bigint				default 0,		
	[DiffDestDate]			bit					default 0,
	[DiffDestSumAmt]		decimal(28,2)		default 0,
	[DiffDesfRowCount]	bigint				default 0,
	[LoadDate]				datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_pipelinestats_unique_pipelinestatsid
on [staging].[PipelineStats] ([PipelineStatsID])

create nonclustered index ncidx_pipelinestats_statsreference
on [staging].[PipelineStats] ([StatsReference])

create nonclustered index ncidx_pipelinestats_sourcetable
on [staging].[PipelineStats] ([SourceTable])

create nonclustered index ncidx_pipelinestats_stagingtable
on [staging].[PipelineStats] ([StagingTable])	

create nonclustered index ncidx_pipelinestats_pendingtable
on [staging].[PipelineStats] ([PendingTable])	

create nonclustered index ncidx_pipelinestats_facttable
on [staging].[PipelineStats] ([FactTable])