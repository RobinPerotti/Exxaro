set ansi_nulls on
go

set quoted_identifier on
go
--drop table  [dim].[Calendar]
create table [dim].[Calendar](
			[CalendarID]				bigint IDENTITY(1,1) NOT NULL,
			[Date]						date							not null,
			[DateAsInt]					int								null,
			[Day]						int								null,
			[DaySuffix]					nvarchar(2)						null,
			[Weekday]					int								null,
			[WeekDayName]				nvarchar(10)					null,
			[WeekDayName_Short]			nvarchar(3)						null,
			[WeekDayName_FirstLetter]	nvarchar(1)						null,
			[DOWInMonth]				int								null,
			[DayOfYear]					int								null,
			[WeekOfMonth]				int								null,
			[WeekOfYear]				int								null,
			[Month]						int								null,
			[MonthName]					nvarchar(10)					null,
			[MonthName_Short]			nvarchar(3)						null,
			[MonthName_FirstLetter]		nvarchar(1)						null,
			[MonthRef]					int								null,
			[Quarter]					int								null,
			[QuarterName]				nvarchar(6)						null,
			[6MonthShort]				nvarchar(20)					null,
			[6MonthLong]				nvarchar(80)					null,
			[MMYYYY]					nvarchar(6)						null,
			[MonthYear]					nvarchar(7)						null,
			[IsWeekend]					bit								null,
			[IsHoliday]					bit								null,
			[HolidayName]				nvarchar(20)					null,
			[SpecialDays]				nvarchar(20)					null,
			[FinancialYear]				int								null,
			[FinancialYearTxt]			nvarchar(4)						null,
			[FinancialQuarter]			int								null,
			[FinancialQuarterTxt]		nvarchar(2)						null,
			[FinancialMonth]			int								null,
			[FinancialMonthTxt]			nvarchar(2)						null,
			[YearStartDate]				date							null,
			[YearEndDate]				date							null,
			[QuarterStartDate]			date							null,
			[QuarterEndDate]			date							null,
			[MonthStartDate]			date							null,
			[MonthEndDate]				date							null,
			[6MonthStartDate]			date							null,
			[6MonthEndDate]				date							null,
			[FirstDateofWeek]			date							null,
			[LastDateofWeek]			date							null,
			[LoadDate]					datetime						default getdate(),
) on [PRIMARY]
go

create unique index idx_calendar_unique_calendarid 
on [dim].[Calendar] ([calendarID])

create index idx_calendar_date
on [dim].[Calendar] ([Date])

