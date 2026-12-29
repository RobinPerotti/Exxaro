set ansi_nulls on	
go

set quoted_identifier on
go

create table [dim].[Calendar](
	[CalendarID]					bigint identity(1,1) primary key,
	[Date]							date				not null,
	[DateTime]						datetime			null,
	[DateAsInt]						bigint			null,
	[Day]								bigint			null,
	[DaySuffix]						nvarchar(2)		null,
	[Weekday]						bigint			null,
	[WeekDayName]					nvarchar(10)	null,
	[WeekDayNameShort]			nvarchar(3)		null,
	[WeekDayNameFirstLetter]	nvarchar(1)		null,
	[DOWInMonth]					bigint			null,
	[DayOfYear]						bigint			null,
	[WeekOfMonth]					bigint			null,
	[WeekOfYear]					bigint			null,
	[Month]							bigint			null,
	[MonthName]						nvarchar(10)	null,
	[MonthNameShort]				nvarchar(3)		null,
	[MonthNameFirstLetter]		nvarchar(1)		null,
	[MonthID]						bigint			null,
	[PeriodRef]						bigint			null,
	[Quarter]						bigint			null,
	[QuarterName]					nvarchar(6)		null,
	[SixMonthShort]				nvarchar(20)	null,
	[SixMonthLong]					nvarchar(80)	null,
	[MMYYYY]							nvarchar(6)		null,
	[YYYY MMM]						nvarchar(10)	null,
	[YYYYMM]							nvarchar(10)	null,
	[IsWeekend]						bit				null,
	[IsHoliday]						bit				null,
	[HolidayName]					nvarchar(255)	null,
	[SpecialDays]					nvarchar(20)	null,
	[FinYear]						bigint			null,
	[FinYearTxt]					nvarchar(4)		null,
	[FinQuarter]					bigint			null,
	[FinQuarterTxt]				nvarchar(2)		NULL,
	[QShort]							nvarchar(2)		NULL,
	[QuarterLong]					nvarchar(10)	null,
	[QuarterWords]					nvarchar(15)	null,
	[FinPeriod]						bigint			null,
	[FinPeriodTxt]					nvarchar(2)		null,
	[YearStartDate]				datetime			null,
	[YearEndDate]					datetime			null,
	[QuarterStartDate]			datetime			null,
	[QuarterEndDate]				datetime			null,
	[MonthStartDate]				datetime			null,
	[MonthEndDate]					datetime			null,
	[SixMonthStartDate]			datetime			null,
	[SixMonthEndDate]				datetime			null,
	[FirstDateofWeek]				datetime			null,
	[LastDateofWeek]				datetime			null,
	[LoadDateTime]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_calendar_unique_calendarid 
on [dim].[Calendar] ([CalendarID])

create nonclustered index incx_calendar_date
on [dim].[Calendar] ([Date])

create nonclustered index incx_calendar_datetime
on [dim].[Calendar] ([DateTime])

create nonclustered index incx_calendar_dateasint
on [dim].[Calendar] ([DateAsInt])