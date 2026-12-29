set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[KPI_Selector](
	[SelectorID]			bigint identity(1,1) primary key,
	[KPICode]				nvarchar(10)		null,
	[KPI]					nvarchar(120)		null,
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_kpi_selector_unique_selectorid 
on [dim].[KPI_Selector] ([SelectorID])




