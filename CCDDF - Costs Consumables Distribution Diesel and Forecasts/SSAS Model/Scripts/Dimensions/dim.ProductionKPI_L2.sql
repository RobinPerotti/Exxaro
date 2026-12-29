set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[ProductionKPI_L2](
	[KPIL2ID]		bigint identity(1,1) primary key,
	[KPI_L2]		nvarchar(255)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_kpi_unique_kpil2id 
on [dim].[ProductionKPI_L2] ([KPIL2ID])

create nonclustered index ncidx_kpi_kpi_l2
on [dim].[ProductionKPI_L2] ([KPI_L2])
