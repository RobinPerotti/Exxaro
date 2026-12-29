set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[ProductionKPI_L1](
	[KPIL1ID]		bigint identity(1,1) primary key,
	[KPI_L1]		nvarchar(255)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_kpi_unique_kpil1id 
on [dim].[ProductionKPI_L1] ([KPIL1ID])

create nonclustered index ncidx_kpi_kpi_l1
on [dim].[ProductionKPI_L1] ([KPI_L1])
