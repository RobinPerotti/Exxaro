set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[ProductionKPI_L3](
	[KPIL3ID]		bigint identity(1,1) primary key,
	[KPI_L3]		nvarchar(255)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_kpil3_unique_kpil3id 
on [dim].[ProductionKPI_L3] ([KPIL3ID])

create nonclustered index ncidx_kpil3_kpi_l3
on [dim].[ProductionKPI_L3] ([KPI_L3])
