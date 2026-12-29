
set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[KPI](
	[KPIID]	bigint identity(1,1) primary key,
	[KPI_L1] nvarchar(255) NULL,
) on [PRIMARY]
go

create unique index idx_kpi_unique_kpiid 
on [dim].[KPI] ([KPIID])

create nonclustered index ncidx_kpi_kpi_l1
on [dim].[KPI] ([KPI_L1])
