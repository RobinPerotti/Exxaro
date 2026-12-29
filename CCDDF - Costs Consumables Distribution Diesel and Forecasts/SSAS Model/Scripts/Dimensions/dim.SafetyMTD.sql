set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[SafetyMTD]
create table [dim].[SafetyMTD](
	[SafetyMTDID]			bigint identity(1,1) primary key,
	[CompanyID]				bigint				not null,
	[BusinessUnitID]		bigint				not null,
	[SortSequence]			int					null,
	[LTIFR]					decimal(28,2)		default 0,
	[FinancialYear]			int					not null,
	[Quarter]				nvarchar(5)			not null,
	[MonthName]				nvarchar(20)		not null,
	[DayFirst]				int					default 1,
	[DayLast]				int					default 1,
	[Trend]					nvarchar(4)			null,
	[Trend1]				nvarchar(4)			null,
	[Trend_LTIFR]			int					default 1,
	[Trend_TRIFR]			int					default 1,
	[TRIFR]					decimal(28,2)		default 0,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_safetymtd_unique_safetymtdid
on [dim].[SafetyMTD] ([SafetyMTDID])

create nonclustered index ncidx_safetymtd_companyid
on [dim].[SafetyMTD] ([CompanyID])

create nonclustered index ncidx_safetymtd_businessunitid
on [dim].[SafetyMTD] ([BusinessUnitID])

create nonclustered index ncidx_safetymtd_financial_year
on [dim].[SafetyMTD] ([FinancialYear])

create nonclustered index ncidx_safetymtd_quarter
on [dim].[SafetyMTD] ([Quarter])

create nonclustered index ncidx_safetymtd_month_name
on [dim].[SafetyMTD] ([MonthName])

insert into [dim].[SafetyMTD]
([CompanyID],	[BusinessUnitID],	[SortSequence],	[LTIFR],	[FinancialYear] ,	[Quarter],	[MonthName],	[DayFirst],[DayLast],	[Trend],	[Trend1],	[Trend_LTIFR],	[Trend_TRIFR],	[TRIFR])
select 2,	2,	1,	'0.02',	2026, 'Qtr 2', 'June', 1, 30,	'down', +'up', 1, 0,  '0.23'
union all select 1,	1,	2,	'0'	  ,	2026, 'Qtr 2', 'June', 1, 30,	'down', +'down', 1, 1,  '0'
union all select 5,	5,	3,	'0'	  ,	2026, 'Qtr 2', 'June', 1, 30,	'down', +'down', 1, 1,  '0'
union all select 3,	3,	4,	'0'	  ,	2026, 'Qtr 2', 'June', 1, 30,	'down', +'down', 1, 1,  '1.29'
union all select 4,	4,	5,	'0'	  ,	2026, 'Qtr 2', 'June', 1, 30,	'down', +'down', 1, 1,  '0'
union all select 6,	6,	6,	'0.01',	2026, 'Qtr 2', 'June', 1, 30,	'down', +'down', 1, 1,  '0.2'



