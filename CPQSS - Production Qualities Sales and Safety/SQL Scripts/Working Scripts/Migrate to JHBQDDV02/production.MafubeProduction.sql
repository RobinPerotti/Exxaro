set ansi_nulls on
go

set quoted_identifier on
go

create table [production].[MafubeProduction](
	[MafubeProductionID]	bigint identity(1,1) primary key,
	[ReportDate]			date			not null,
	[KPI]					nvarchar(255)	not null,
	[UnitOfMeasure]			nvarchar(100)	null,
	[Product]				nvarchar(100)	null,
	[Scenario]				nvarchar(100)	null,
	[Value]					decimal(28, 4)	default 0,
	[Category]				nvarchar(100)	null,
	[LoadDate]				datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_mafubeproduction_unique_mafubeproductionid
on [production].[MafubeProduction] ([MafubeProductionID])

create nonclustered index ncidx_mafubeproduction_report_date
on [production].[MafubeProduction] ([ReportDate])

create nonclustered index ncidx_mafubeproduction_kpi
on [production].[MafubeProduction] ([KPI])

create nonclustered index ncidx_mafubeproduction_unit_of_measure
on [production].[MafubeProduction] ([UnitOfMeasure])

create nonclustered index ncidx_mafubeproduction_product
on [production].[MafubeProduction] ([Product])

create nonclustered index ncidx_mafubeproduction_scenario
on [production].[MafubeProduction] ([Scenario])

create nonclustered index ncidx_mafubeproduction_category
on [production].[MafubeProduction] ([Category])