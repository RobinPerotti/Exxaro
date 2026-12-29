set ansi_nulls on
go

set quoted_identifier on
go
--drop table [production].[GGProduction]
create table [production].[GGProduction](
	[GGProductionID]	bigint identity(1,1) primary key,
	[MeasureID]			bigint			null,
	[PeriodStart]		datetime		null,
	[Value]				float			default 0,
	[DisplayName_L1]	nvarchar(500)	null,
	[Version]			nvarchar(100)	null,
	[IntervalType]		nvarchar(50)	null,
	[DisplayName_L3]	nvarchar(500)	null,
	[KPI]				nvarchar(255)	null,
	[KPI_L1]			nvarchar(255)	null,
	[KPI_L2]			nvarchar(255)	null,
	[KPI_L3]			nvarchar(255)	null,
	[KPI_L4]			float			null,
	[KPI_L5]			nvarchar(255)	null,
	[LastUpdate]		datetime		null,
	[Location]			nvarchar(255)	null,
	[LOC_L1]			nvarchar(255)	null,
	[LOC_L2]			nvarchar(255)	null,
	[LOC_L3]			nvarchar(255)	null,
	[LOC_L4]			nvarchar(255)	null,
	[LOC_L5]			nvarchar(255)	null,
	[LimitLowLow]		float			null,
	[LimitLow]			float			null,
	[LimitHigh]			float			null,
	[LimitHighHigh]		float			null,
	[LoadDateTime]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_ggproduction_unique_ggproductionid
on [production].[GGProduction] ([GGProductionID])

create nonclustered index ncix_ggproduction_measureid
on [production].[GGProduction] ([MeasureID])

create nonclustered index ncix_ggproduction_periodstart
on [production].[GGProduction] ([PeriodStart])

create nonclustered index ncix_ggproduction_value
on [production].[GGProduction] ([Value])

create nonclustered index ncix_ggproduction_displayname_l1
on [production].[GGProduction] ([DisplayName_L1])

create nonclustered index ncix_ggproduction_version
on [production].[GGProduction] ([Version])

create nonclustered index ncix_ggproduction_intervaltype
on [production].[GGProduction] ([IntervalType])

create nonclustered index ncix_ggproduction_displayname_l3
on [production].[GGProduction] ([DisplayName_L3])

create nonclustered index ncix_ggproduction_kpi
on [production].[GGProduction] ([KPI])
		
create nonclustered index ncix_ggproduction_kpi_l1
on [production].[GGProduction] ([KPI_L1])	

create nonclustered index ncix_ggproduction_kpi_l2
on [production].[GGProduction] ([KPI_L2])

create nonclustered index ncix_ggproduction_kpi_l3
on [production].[GGProduction] ([KPI_L3])	

create nonclustered index ncix_ggproduction_kpi_l4
on [production].[GGProduction] ([KPI_L4])	

create nonclustered index ncix_ggproduction_kpi_l5
on [production].[GGProduction] ([KPI_L5])	

create nonclustered index ncix_ggproduction_location
on [production].[GGProduction] ([Location])	

create nonclustered index ncix_ggproduction_loc_l1
on [production].[GGProduction] ([LOC_L1])	

create nonclustered index ncix_ggproduction_loc_l2
on [production].[GGProduction] ([LOC_L2])	

create nonclustered index ncix_ggproduction_loc_l3
on [production].[GGProduction] ([LOC_L3])	

create nonclustered index ncix_ggproduction_loc_l4
on [production].[GGProduction] ([LOC_L4])	

create nonclustered index ncix_ggproduction_loc_l5
on [production].[GGProduction] ([LOC_L5])	