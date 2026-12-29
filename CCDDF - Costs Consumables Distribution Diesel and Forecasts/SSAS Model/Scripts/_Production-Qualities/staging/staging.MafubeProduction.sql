set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[MafubeProduction]
create table [staging].[MafubeProduction](
	[MafubeProductionID]	bigint identity(1,1) primary key,
	[ReportDate]			date				not null,
	[KPI]						nvarchar(255)	not null,
	[UnitOfMeasure]		nvarchar(100)	null,
	[Product]				nvarchar(100)	null,
	[Scenario]				nvarchar(100)	null,
	[Value]					decimal(28, 4)	default 0,
	[Category]				nvarchar(100)	null,
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_mafubeproduction_unique_mafubeproductionid
on [staging].[MafubeProduction] ([MafubeProductionID])

create nonclustered index incx_mafubeproduction_reportdate
on [staging].[MafubeProduction] ([ReportDate])

create nonclustered index incx_mafubeproduction_kpi
on [staging].[MafubeProduction] ([KPI])

create nonclustered index incx_mafubeproduction_unitofmeasure
on [staging].[MafubeProduction] ([UnitOfMeasure])

create nonclustered index incx_mafubeproduction_product
on [staging].[MafubeProduction] ([Product])

create nonclustered index incx_mafubeproduction_scenario
on [staging].[MafubeProduction] ([Scenario])

create nonclustered index incx_mafubeproduction_category
on [staging].[MafubeProduction] ([Category])
