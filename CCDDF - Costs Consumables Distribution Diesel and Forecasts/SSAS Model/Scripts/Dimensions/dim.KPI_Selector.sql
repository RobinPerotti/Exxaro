go

set quoted_identifier on
go

create table [dim].[KPI_Selector](
	[KPI_SelectorID]	bigint identity(1,1) primary key,
	[KPICode]			nvarchar(50)   null,
	[KPIName]			nvarchar(255)  null,
	[LoadDate]			datetime	   default getdate(),
) on [PRIMARY]
go

create unique index idx_kpi_selector_unique_kpi_selectorid
on [dim].[KPI_Selector] ([KPI_SelectorID])

create nonclustered index incx_kpi_selector_kpicode
on[dim].[KPI_Selector] ([KPICode])
