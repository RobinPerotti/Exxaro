set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[ScenarioAxis]
create table [dim].[ScenarioAxis](
	[ScenarioAxisID]		bigint identity(1,1) primary key,
	[Group]					nvarchar(20)		not null,
	[Scenario]				nvarchar(255)		null,
	[ScenarioAxisVisible]	bit					default 0,
	[SortSequence]			int					null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_scenarioaxis_unique_scenarioaxisid 
on [dim].[ScenarioAxis] ([ScenarioAxisID])

create nonclustered index ncidx_scenarioaxis_group
on [dim].[ScenarioAxis] ([Group])

create nonclustered index ncidx_scenarioaxis_scenario
on [dim].[ScenarioAxis] ([Scenario])


--insert into [dim].[ScenarioAxis]
--([Group], [Scenario], [ScenarioAxisVisible], [SortSequence])
--select 'QTD/YTD',	'QTD Budget',						0,		11
--union all select 'QTD/YTD',	'QTD Forecast',						0,		12
--union all select 'QTD/YTD',	'QTD Actual',						0,		13
--union all select 'QTD/YTD',	'QTD Variance % (Bud vs Act)',		0,		14
--union all select 'QTD/YTD',	'QTD Variance % (FC vs Act)',		0,		15
--union all select 'QTD/YTD',	'YTD Budget',						0,		16
--union all select 'QTD/YTD',	'YTD Forecast',						0,		17
--union all select 'QTD/YTD',	'YTD Actual',						0,		18
--union all select 'QTD/YTD',	'YTD Variance % (Bud vs Act)',		0,		19
--union all select 'QTD/YTD',	'YTD Variance % (FC vs Act)',		0,		20
--union all select 'WTD/MTD',	'WTD Budget',						1,		1
--union all select 'WTD/MTD',	'WTD Forecast',						1,		2
--union all select 'WTD/MTD',	'WTD Actual',						1,		3
--union all select 'WTD/MTD',	'WTD Variance % (Bud vs Act)',		1,		4
--union all select 'WTD/MTD',	'WTD Variance % (FC vs Act)',		1,		5
--union all select 'WTD/MTD',	'MTD Budget',						1,		6
--union all select 'WTD/MTD',	'MTD Forecast',						1,		7
--union all select 'WTD/MTD',	'MTD Actual',						1,		8
--union all select 'WTD/MTD',	'MTD Variance % (Bud vs Act)',		1,		9
--union all select 'WTD/MTD',	'MTD Variance % (FC vs Act)',		1,		10






















