
--create table dbo.RobinPerotti (
--				[RobinPerottiID]		bigint identity(1,1) primary key,
--				[Date]			datetime			null,
--				[Reference]		nvarchar(10)	null,
--				[Employee]		nvarchar(20)	null,
--				[Narration]		nvarchar(500)	null,
--				[Amount]			decimal(28,2)	default 0,
--				[LoadDate]		datetime			default getdate()
--				) on [Primary]

--create table staging.Robin (
--				[RobinID]		bigint identity(1,1) primary key,
--				[Date]			datetime			null,
--				[Reference]		nvarchar(10)	null,
--				[Employee]		nvarchar(20)	null,
--				[Narration]		nvarchar(500)	null,
--				[Amount]			decimal(28,2)	default 0,
--				[LoadDate]		datetime			default getdate()
--				) on [Primary]


--create table pending.RJP (
--				[RJPID]		bigint identity(1,1) primary key,
--				[TranDate]		datetime			null,
--				[Date]			datetime			null,
--				[Reference]		nvarchar(10)	null,
--				[Employee]		nvarchar(20)	null,
--				[Narration]		nvarchar(500)	null,
--				[Amount]			decimal(28,2)	default 0,
--				[LoadDate]		datetime			default getdate()
--				) on [Primary]

--create table fact.RJPerotti (
--				[RJPerottiID]	bigint identity(1,1) primary key,
--				[TranDate]		datetime			null,
--				[Date]			datetime			null,
--				[Reference]		nvarchar(10)	null,
--				[Employee]		nvarchar(20)	null,
--				[Narration]		nvarchar(500)	null,
--				[Amount]			decimal(28,2)	default 0,
--				[LoadDate]		datetime			default getdate()
--				) on [Primary]

--insert into [stagun.[RJP]
--				([TranDate], [Date], [Reference], [Employee], [Amount])
--select [Date] TranDate, [Date], [Reference], [Employee], [Amount]
select *
into #Temp
from (
select  top 10		[Date]													[Date], 
						concat(upper(substring(WeekDayName,2,3)),
								 cast(PeriodRef as nvarchar(6)),
								 [MonthNameFirstLetter])					[Reference],
						case when [WeekDayNameFirstLetter] = 'S' then 'Joey'
							  when [WeekDayNameFirstLetter] = 'T' then 'Joseph'
							  when [WeekDayNameFirstLetter] = 'W' then 'Joe'
							  else 'Mr J' end									[Employee],
						concat(QuarterName,' Narration of ',[MonthName],' for ',cast(Year([date]) as nvarchar(4))) [Narration],
						([PeriodRef]/[WeekOfYear])/[Quarter] [Amount]
from				[dim].[Calendar] 
where [YYYY MMM] = '2026 Aug'
union all
select  top 10		[Date]													[Date], 
						concat(upper(substring(WeekDayName,2,3)),
								 cast(PeriodRef as nvarchar(6)),
								 [MonthNameFirstLetter])					[Reference],
						case when [WeekDayNameFirstLetter] = 'S' then 'Joey'
							  when [WeekDayNameFirstLetter] = 'T' then 'Joseph'
							  when [WeekDayNameFirstLetter] = 'W' then 'Joe'
							  else 'Mr J' end									[Employee],
						concat(QuarterName,' Narration of ',[MonthName],' for ',cast(Year([date]) as nvarchar(4))) Narration,
						([PeriodRef]/[WeekOfYear])/[Quarter] [Amount]
						from				[dim].[Calendar]
where			MonthID = 202609
union all

select  top 10		[Date]													[Date], 
						concat(upper(substring(WeekDayName,2,3)),
								 cast(PeriodRef as nvarchar(6)),
								 [MonthNameFirstLetter])					[Reference],
						case when [WeekDayNameFirstLetter] = 'S' then 'Joey'
							  when [WeekDayNameFirstLetter] = 'T' then 'Joseph'
							  when [WeekDayNameFirstLetter] = 'W' then 'Joe'
							  else 'Mr J' end									[Employee],
						concat(QuarterName,' Narration of ',[MonthName],' for ',cast(Year([date]) as nvarchar(4))) Narration,
						([PeriodRef]/[WeekOfYear])/[Quarter] [Amount]
from				[dim].[Calendar]
where [YYYY MMM] = '2026 Jul'
union all
select  top 10		[Date]													[Date], 
						concat(upper(substring(WeekDayName,2,3)),
								 cast(PeriodRef as nvarchar(6)),
								 [MonthNameFirstLetter])					[Reference],
						case when [WeekDayNameFirstLetter] = 'S' then 'Joey'
							  when [WeekDayNameFirstLetter] = 'T' then 'Joseph'
							  when [WeekDayNameFirstLetter] = 'W' then 'Joe'
							  else 'Mr J' end									[Employee],
						concat(QuarterName,' Narration of ',[MonthName],' for ',cast(Year([date]) as nvarchar(4))) Narration,
						([PeriodRef]/[WeekOfYear])/[Quarter] [Amount]
from				[dim].[Calendar]
where [YYYY MMM] = '2026 Jun'
union all
select  top 10		[Date]													[Date], 
						concat(upper(substring(WeekDayName,2,3)),
								 cast(PeriodRef as nvarchar(6)),
								 [MonthNameFirstLetter])					[Reference],
						case when [WeekDayNameFirstLetter] = 'S' then 'Joey'
							  when [WeekDayNameFirstLetter] = 'T' then 'Joseph'
							  when [WeekDayNameFirstLetter] = 'W' then 'Joe'
							  else 'Mr J' end									[Employee],
						concat(QuarterName,' Narration of ',[MonthName],' for ',cast(Year([date]) as nvarchar(4))) Narration,
						([PeriodRef]/[WeekOfYear])/[Quarter] [Amount]
from				[dim].[Calendar]
where [YYYY MMM] = '2026 May'
union all
select  top 10		[Date]													[Date], 
						concat(upper(substring(WeekDayName,2,3)),
								 cast(PeriodRef as nvarchar(6)),
								 [MonthNameFirstLetter])					[Reference],
						case when [WeekDayNameFirstLetter] = 'S' then 'Joey'
							  when [WeekDayNameFirstLetter] = 'T' then 'Joseph'
							  when [WeekDayNameFirstLetter] = 'W' then 'Joe'
							  else 'Mr J' end									[Employee],
						concat(QuarterName,' Narration of ',[MonthName],' for ',cast(Year([date]) as nvarchar(4))) Narration,
						([PeriodRef]/[WeekOfYear])/[Quarter] [Amount]
from				[dim].[Calendar]
where [YYYY MMM] = '2026 Apr'
union all
select  top 10		[Date]													[Date], 
						concat(upper(substring(WeekDayName,2,3)),
								 cast(PeriodRef as nvarchar(6)),
								 [MonthNameFirstLetter])					[Reference],
						case when [WeekDayNameFirstLetter] = 'S' then 'Joey'
							  when [WeekDayNameFirstLetter] = 'T' then 'Joseph'
							  when [WeekDayNameFirstLetter] = 'W' then 'Joe'
							  else 'Mr J' end									[Employee],
						concat(QuarterName,' Narration of ',[MonthName],' for ',cast(Year([date]) as nvarchar(4))) Narration,
						([PeriodRef]/[WeekOfYear])/[Quarter] [Amount]
from				[dim].[Calendar]
) T


insert into [pending].[RJP]
	([TranDate], [Date], [Reference], [Employee], [Narration], [Amount])
select dateadd(Month,-6,[Date]) as TranDate, dateadd(Month,-6,[Date]), [Reference], [Employee], [Narration], [Amount]
from #Temp


