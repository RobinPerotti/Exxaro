set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[ProductionKPI_L5](
	[KPIL5ID]		bigint identity(1,1) primary key,
	[KPI_L5]		nvarchar(255)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_kpil5_unique_kpil5id 
on [dim].[ProductionKPI_L5] ([KPIL5ID])

create nonclustered index ncidx_kpil5_kpi_l5
on [dim].[ProductionKPI_L5] ([KPI_L5])
