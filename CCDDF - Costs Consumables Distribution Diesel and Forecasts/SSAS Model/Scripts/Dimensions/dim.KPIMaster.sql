set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[KPIMaster]
create table [dim].[KPIMaster](
	[KPIMasterID]			bigint identity(1,1) primary key,
	[CompanyID]				bigint				not null,
	[BusinessUnitID]		bigint				not null,
	[KPIMasterType]			nvarchar(100)		not null,
	[KPIMasterName]			nvarchar(200)		not null,
	[KPIMasterSortSequence]	int					default 0,
	[TableName]				nvarchar(200)		null,
	[ColumnName]			nvarchar(200)		null,
	[CustomName]			nvarchar(200)		null,
	[CustomCode]			nvarchar(200)		null,
	[CustomSortSequence]	int					default 0,
	[HasCalculation]		int					default 0,		-- 0 - No Calc, 1 - Calculation
	[Formula]				nvarchar(200)		null,
	[Factor]				decimal(28,3)		default 0,
	[KPILevel1]				nvarchar(200)		null,
	[KPILevel2]				nvarchar(200)		null,
	[KPILevel3]				nvarchar(200)		null,
	[KPILevel4]				nvarchar(200)		null,
	[KPILevel5]				nvarchar(200)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_kpimaster_unique_kpimasterid
on [dim].[KPIMaster] ([KPIMasterID])

create nonclustered index ncix_kpimaster_company_id
on [dim].[KPIMaster] ([CompanyID])

create nonclustered index ncix_kpimaster_business_unit_id
on [dim].[KPIMaster] ([BusinessUnitID])

create nonclustered index ncix_kpimaster_kpimastertype
on [dim].[KPIMaster] ([KPIMasterType])

create nonclustered index ncix_kpimaster_kpimastername
on [dim].[KPIMaster] ([KPIMasterName])

create nonclustered index ncix_kpimaster_tablename
on [dim].[KPIMaster] ([TableName])

create nonclustered index ncix_kpimaster_column_name
on [dim].[KPIMaster] ([ColumnName])

create nonclustered index ncix_kpimaster_custom_name
on [dim].[KPIMaster] ([CustomName])

create nonclustered index ncix_kpimaster_custom_code
on [dim].[KPIMaster] ([CustomCode])

create nonclustered index ncix_kpimaster_hascalculation
on [dim].[KPIMaster] ([HasCalculation])

create nonclustered index ncix_kpimaster_formula
on [dim].[KPIMaster] ([Formula])

create nonclustered index ncix_kpimaster_factor
on [dim].[KPIMaster] ([Factor])

create nonclustered index ncix_kpimaster_kpimastersortsequence
on [dim].[KPIMaster] ([KPIMasterSortSequence])

create nonclustered index ncix_kpimaster_customsortsequence
on [dim].[KPIMaster] ([CustomSortSequence])

--insert into [dim].[Product](
--[ProductCode], [ProductName])
--select 'PSC', 'Power Station Coal'
--union all select 'RB1',		'Premium/High-Grade Thermal Coal'
--union all select 'RB2',		'Mid-Grade Thermal Coal'
--union all select 'RB3',		'Standard Grade Thermal Coal'
--union all select 'RB4',		'Low-Grade - Cost-Effective Export Thermal Coal'

