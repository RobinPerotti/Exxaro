set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[ProductionKPI]
create table [dim].[ProductionKPI](
	[KPIID]				bigint identity(1,1) primary key,
	[KPI]					nvarchar(255)	not null,
	[KPIDescription]	nvarchar(255)	not null,
	[LoadDate]			datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_kpi_unique_kpiid 
on [dim].[ProductionKPI] ([KPIID])

create nonclustered index ncidx_kpi_kpi
on [dim].[ProductionKPI] ([KPI])

create nonclustered index ncidx_kpi_kpidescription
on [dim].[ProductionKPI] ([KPIDescription])

