set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[ProductionKPI_L4](
	[KPIL4ID]		bigint identity(1,1) primary key,
	[KPI_L4]		nvarchar(255)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_kpil4_unique_kpil4id 
on [dim].[ProductionKPI_L4] ([KPIL4ID])

create nonclustered index ncidx_kpil4_kpi_l4
on [dim].[ProductionKPI_L4] ([KPI_L4])
