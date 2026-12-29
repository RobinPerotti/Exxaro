set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[LpnProduction]
create table [staging].[LpnProduction](
	[LpnProductionID]		bigint identity(1,1) primary key,
	[CapturedDate]			date					not null,
	[PeriodStart]			date					not null,
	[PeriodEnd]				date					not null,
	[Period]					nvarchar(100)		not null,
	[Scenario]				nvarchar(100)		not null,
	[Unit]					nvarchar(100)		not null,
	[Theme]					nvarchar(100)		not null,
	[Region]					nvarchar(100)		not null,
	[BU]						nvarchar(100)		not null,
	[Value]					decimal(18, 2)		null,
	[KPI]						nvarchar(50)		null,
	[Sub_KPI]				nvarchar(50)		null,
	[Sub_KPI2]				nvarchar(50)		null,
	[LoadDateTime]			datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_lpnproduction_unique_lpnproductionid 
on [staging].[LpnProduction] ([LpnProductionID])

create nonclustered index incx_lpnproduction_scenario
on [staging].[LpnProduction] ([Scenario])

create nonclustered index incx_lpnproduction_unit
on [staging].[LpnProduction] ([Unit])

create nonclustered index incx_lpnproduction_theme
on [staging].[LpnProduction] ([Theme])

create nonclustered index incx_lpnproduction_region
on [staging].[LpnProduction] ([Region])

create nonclustered index incx_lpnproduction_bu
on [staging].[LpnProduction] ([BU])

create nonclustered index incx_lpnproduction_kpi
on [staging].[LpnProduction] ([KPI])

create nonclustered index incx_lpnproduction_sub_kpi
on [staging].[LpnProduction] ([Sub_KPI])

create nonclustered index incx_lpnproduction_sub_kpi2
on [staging].[LpnProduction] ([Sub_KPI2])

