set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[SafetyWTD]
create table [dim].[SafetyWTD](
	[SafetyWTDID]			bigint identity(1,1) primary key,
	[FinancialYear]			int					not null,
	[Quarter]				nvarchar(5)			not null,
	[MonthName]				nvarchar(20)		not null,
	[DayNumber]				int					default 1,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_safetywtd_unique_safetywtdid
on [dim].[SafetyWTD] ([SafetyWTDID])

create nonclustered index ncidx_safetywtd_financial_year
on [dim].[SafetyWTD] ([FinancialYear])

create nonclustered index ncidx_safetywtd_quarter
on [dim].[SafetyWTD] ([Quarter])

create nonclustered index ncidx_safetywtd_month_name
on [dim].[SafetyWTD] ([MonthName])

--insert into [dim].[SafetyWTD]
--([FinancialYear] ,	[Quarter],	[MonthName],	[DayNumber])
--select 2026, 'Qtr 1', 'January', 1
--union all select 2026, 'Qtr 1', 'January', 2
--union all select 2026, 'Qtr 1', 'January', 3
--union all select 2026, 'Qtr 1', 'January', 4
--union all select 2026, 'Qtr 1', 'January', 5
--union all select 2026, 'Qtr 1', 'January', 6
--union all select 2026, 'Qtr 1', 'January', 7
--union all select 2026, 'Qtr 1', 'January', 8
--union all select 2026, 'Qtr 1', 'January', 9
--union all select 2026, 'Qtr 1', 'January', 10
--union all select 2026, 'Qtr 1', 'January', 11
--union all select 2026, 'Qtr 1', 'January', 12
--union all select 2026, 'Qtr 1', 'January', 13
--union all select 2026, 'Qtr 1', 'January', 14
--union all select 2026, 'Qtr 1', 'January', 15
--union all select 2026, 'Qtr 1', 'January', 16
--union all select 2026, 'Qtr 1', 'January', 17
--union all select 2026, 'Qtr 1', 'January', 18
--union all select 2026, 'Qtr 1', 'January', 19
--union all select 2026, 'Qtr 1', 'January', 20
--union all select 2026, 'Qtr 1', 'January', 21
--union all select 2026, 'Qtr 1', 'January', 22
--union all select 2026, 'Qtr 1', 'January', 23
--union all select 2026, 'Qtr 1', 'January', 24
--union all select 2026, 'Qtr 1', 'January', 25
--union all select 2026, 'Qtr 1', 'January', 26
--union all select 2026, 'Qtr 1', 'January', 27
--union all select 2026, 'Qtr 1', 'January', 28
--union all select 2026, 'Qtr 1', 'January', 29
--union all select 2026, 'Qtr 1', 'January', 30
--union all select 2026, 'Qtr 1', 'January', 31
--union all select 2026, 'Qtr 1', 'February', 1
--union all select 2026, 'Qtr 1', 'February', 2
--union all select 2026, 'Qtr 1', 'February', 3
--union all select 2026, 'Qtr 1', 'February', 4
--union all select 2026, 'Qtr 1', 'February', 5
--union all select 2026, 'Qtr 1', 'February', 6
--union all select 2026, 'Qtr 1', 'February', 7
--union all select 2026, 'Qtr 1', 'February', 8
--union all select 2026, 'Qtr 1', 'February', 9
--union all select 2026, 'Qtr 1', 'February', 10
--union all select 2026, 'Qtr 1', 'February', 11
--union all select 2026, 'Qtr 1', 'February', 12
--union all select 2026, 'Qtr 1', 'February', 13
--union all select 2026, 'Qtr 1', 'February', 14
--union all select 2026, 'Qtr 1', 'February', 15
--union all select 2026, 'Qtr 1', 'February', 16
--union all select 2026, 'Qtr 1', 'February', 17
--union all select 2026, 'Qtr 1', 'February', 18
--union all select 2026, 'Qtr 1', 'February', 19
--union all select 2026, 'Qtr 1', 'February', 20
--union all select 2026, 'Qtr 1', 'February', 21
--union all select 2026, 'Qtr 1', 'February', 22
--union all select 2026, 'Qtr 1', 'February', 23
--union all select 2026, 'Qtr 1', 'February', 24
--union all select 2026, 'Qtr 1', 'February', 25
--union all select 2026, 'Qtr 1', 'February', 26
--union all select 2026, 'Qtr 1', 'February', 27
--union all select 2026, 'Qtr 1', 'February', 28
--union all select 2026, 'Qtr 1', 'March', 1
--union all select 2026, 'Qtr 1', 'March', 2
--union all select 2026, 'Qtr 1', 'March', 3
--union all select 2026, 'Qtr 1', 'March', 4
--union all select 2026, 'Qtr 1', 'March', 5
--union all select 2026, 'Qtr 1', 'March', 6
--union all select 2026, 'Qtr 1', 'March', 7
--union all select 2026, 'Qtr 1', 'March', 8
--union all select 2026, 'Qtr 1', 'March', 9
--union all select 2026, 'Qtr 1', 'March', 10
--union all select 2026, 'Qtr 1', 'March', 11
--union all select 2026, 'Qtr 1', 'March', 12
--union all select 2026, 'Qtr 1', 'March', 13
--union all select 2026, 'Qtr 1', 'March', 14
--union all select 2026, 'Qtr 1', 'March', 15
--union all select 2026, 'Qtr 1', 'March', 16
--union all select 2026, 'Qtr 1', 'March', 17
--union all select 2026, 'Qtr 1', 'March', 18
--union all select 2026, 'Qtr 1', 'March', 19
--union all select 2026, 'Qtr 1', 'March', 20
--union all select 2026, 'Qtr 1', 'March', 21
--union all select 2026, 'Qtr 1', 'March', 22
--union all select 2026, 'Qtr 1', 'March', 23
--union all select 2026, 'Qtr 1', 'March', 24
--union all select 2026, 'Qtr 1', 'March', 25
--union all select 2026, 'Qtr 1', 'March', 26
--union all select 2026, 'Qtr 1', 'March', 27
--union all select 2026, 'Qtr 1', 'March', 28
--union all select 2026, 'Qtr 1', 'March', 29
--union all select 2026, 'Qtr 1', 'March', 30
--union all select 2026, 'Qtr 1', 'March', 31
--union all select 2026, 'Qtr 2', 'April', 1
--union all select 2026, 'Qtr 2', 'April', 2
--union all select 2026, 'Qtr 2', 'April', 3
--union all select 2026, 'Qtr 2', 'April', 4
--union all select 2026, 'Qtr 2', 'April', 5
--union all select 2026, 'Qtr 2', 'April', 6
--union all select 2026, 'Qtr 2', 'April', 7
--union all select 2026, 'Qtr 2', 'April', 8
--union all select 2026, 'Qtr 2', 'April', 9
--union all select 2026, 'Qtr 2', 'April', 10
--union all select 2026, 'Qtr 2', 'April', 11
--union all select 2026, 'Qtr 2', 'April', 12
--union all select 2026, 'Qtr 2', 'April', 13
--union all select 2026, 'Qtr 2', 'April', 14
--union all select 2026, 'Qtr 2', 'April', 15
--union all select 2026, 'Qtr 2', 'April', 16
--union all select 2026, 'Qtr 2', 'April', 17
--union all select 2026, 'Qtr 2', 'April', 18
--union all select 2026, 'Qtr 2', 'April', 19
--union all select 2026, 'Qtr 2', 'April', 20
--union all select 2026, 'Qtr 2', 'April', 21
--union all select 2026, 'Qtr 2', 'April', 22
--union all select 2026, 'Qtr 2', 'April', 23
--union all select 2026, 'Qtr 2', 'April', 24
--union all select 2026, 'Qtr 2', 'April', 25
--union all select 2026, 'Qtr 2', 'April', 26
--union all select 2026, 'Qtr 2', 'April', 27
--union all select 2026, 'Qtr 2', 'April', 28
--union all select 2026, 'Qtr 2', 'April', 29
--union all select 2026, 'Qtr 2', 'April', 30
--union all select 2026, 'Qtr 2', 'May', 1
--union all select 2026, 'Qtr 2', 'May', 2
--union all select 2026, 'Qtr 2', 'May', 3
--union all select 2026, 'Qtr 2', 'May', 4
--union all select 2026, 'Qtr 2', 'May', 5
--union all select 2026, 'Qtr 2', 'May', 6
--union all select 2026, 'Qtr 2', 'May', 7
--union all select 2026, 'Qtr 2', 'May', 8
--union all select 2026, 'Qtr 2', 'May', 9
--union all select 2026, 'Qtr 2', 'May', 10
--union all select 2026, 'Qtr 2', 'May', 11
--union all select 2026, 'Qtr 2', 'May', 12
--union all select 2026, 'Qtr 2', 'May', 13
--union all select 2026, 'Qtr 2', 'May', 14
--union all select 2026, 'Qtr 2', 'May', 15
--union all select 2026, 'Qtr 2', 'May', 16
--union all select 2026, 'Qtr 2', 'May', 17
--union all select 2026, 'Qtr 2', 'May', 18
--union all select 2026, 'Qtr 2', 'May', 19
--union all select 2026, 'Qtr 2', 'May', 20
--union all select 2026, 'Qtr 2', 'May', 21
--union all select 2026, 'Qtr 2', 'May', 22
--union all select 2026, 'Qtr 2', 'May', 23
--union all select 2026, 'Qtr 2', 'May', 24
--union all select 2026, 'Qtr 2', 'May', 25
--union all select 2026, 'Qtr 2', 'May', 26
--union all select 2026, 'Qtr 2', 'May', 27
--union all select 2026, 'Qtr 2', 'May', 28
--union all select 2026, 'Qtr 2', 'May', 29
--union all select 2026, 'Qtr 2', 'May', 30
--union all select 2026, 'Qtr 2', 'May', 31
--union all select 2026, 'Qtr 2', 'June', 1
--union all select 2026, 'Qtr 2', 'June', 2
--union all select 2026, 'Qtr 2', 'June', 3
--union all select 2026, 'Qtr 2', 'June', 4
--union all select 2026, 'Qtr 2', 'June', 5
--union all select 2026, 'Qtr 2', 'June', 6
--union all select 2026, 'Qtr 2', 'June', 7
--union all select 2026, 'Qtr 2', 'June', 8
--union all select 2026, 'Qtr 2', 'June', 9
--union all select 2026, 'Qtr 2', 'June', 10
--union all select 2026, 'Qtr 2', 'June', 11
--union all select 2026, 'Qtr 2', 'June', 12
--union all select 2026, 'Qtr 2', 'June', 13
--union all select 2026, 'Qtr 2', 'June', 14
--union all select 2026, 'Qtr 2', 'June', 15
--union all select 2026, 'Qtr 2', 'June', 16
--union all select 2026, 'Qtr 2', 'June', 17
--union all select 2026, 'Qtr 2', 'June', 18
--union all select 2026, 'Qtr 2', 'June', 19
--union all select 2026, 'Qtr 2', 'June', 20
--union all select 2026, 'Qtr 2', 'June', 21
--union all select 2026, 'Qtr 2', 'June', 22
--union all select 2026, 'Qtr 2', 'June', 23
--union all select 2026, 'Qtr 2', 'June', 24
--union all select 2026, 'Qtr 2', 'June', 25
--union all select 2026, 'Qtr 2', 'June', 26
--union all select 2026, 'Qtr 2', 'June', 27
--union all select 2026, 'Qtr 2', 'June', 28
--union all select 2026, 'Qtr 2', 'June', 29
--union all select 2026, 'Qtr 2', 'June', 30
--union all select 2026, 'Qtr 3', 'July', 1
--union all select 2026, 'Qtr 3', 'July', 2
--union all select 2026, 'Qtr 3', 'July', 3
--union all select 2026, 'Qtr 3', 'July', 4
--union all select 2026, 'Qtr 3', 'July', 5
--union all select 2026, 'Qtr 3', 'July', 6
--union all select 2026, 'Qtr 3', 'July', 7
--union all select 2026, 'Qtr 3', 'July', 8
--union all select 2026, 'Qtr 3', 'July', 9
--union all select 2026, 'Qtr 3', 'July', 10
--union all select 2026, 'Qtr 3', 'July', 11
--union all select 2026, 'Qtr 3', 'July', 12
--union all select 2026, 'Qtr 3', 'July', 13
--union all select 2026, 'Qtr 3', 'July', 14
--union all select 2026, 'Qtr 3', 'July', 15
--union all select 2026, 'Qtr 3', 'July', 16
--union all select 2026, 'Qtr 3', 'July', 17
--union all select 2026, 'Qtr 3', 'July', 18
--union all select 2026, 'Qtr 3', 'July', 19
--union all select 2026, 'Qtr 3', 'July', 20
--union all select 2026, 'Qtr 3', 'July', 21
--union all select 2026, 'Qtr 3', 'July', 22
--union all select 2026, 'Qtr 3', 'July', 23
--union all select 2026, 'Qtr 3', 'July', 24
--union all select 2026, 'Qtr 3', 'July', 25
--union all select 2026, 'Qtr 3', 'July', 26
--union all select 2026, 'Qtr 3', 'July', 27
--union all select 2026, 'Qtr 3', 'July', 28
--union all select 2026, 'Qtr 3', 'July', 29
--union all select 2026, 'Qtr 3', 'July', 30
--union all select 2026, 'Qtr 3', 'July', 31
--union all select 2026, 'Qtr 3', 'August', 1
--union all select 2026, 'Qtr 3', 'August', 2
--union all select 2026, 'Qtr 3', 'August', 3
--union all select 2026, 'Qtr 3', 'August', 4
--union all select 2026, 'Qtr 3', 'August', 5
--union all select 2026, 'Qtr 3', 'August', 6
--union all select 2026, 'Qtr 3', 'August', 7
--union all select 2026, 'Qtr 3', 'August', 8
--union all select 2026, 'Qtr 3', 'August', 9
--union all select 2026, 'Qtr 3', 'August', 10
--union all select 2026, 'Qtr 3', 'August', 11
--union all select 2026, 'Qtr 3', 'August', 12
--union all select 2026, 'Qtr 3', 'August', 13
--union all select 2026, 'Qtr 3', 'August', 14
--union all select 2026, 'Qtr 3', 'August', 15
--union all select 2026, 'Qtr 3', 'August', 16
--union all select 2026, 'Qtr 3', 'August', 17
--union all select 2026, 'Qtr 3', 'August', 18
--union all select 2026, 'Qtr 3', 'August', 19
--union all select 2026, 'Qtr 3', 'August', 20
--union all select 2026, 'Qtr 3', 'August', 21
--union all select 2026, 'Qtr 3', 'August', 22
--union all select 2026, 'Qtr 3', 'August', 23
--union all select 2026, 'Qtr 3', 'August', 24
--union all select 2026, 'Qtr 3', 'August', 25
--union all select 2026, 'Qtr 3', 'August', 26
--union all select 2026, 'Qtr 3', 'August', 27
--union all select 2026, 'Qtr 3', 'August', 28
--union all select 2026, 'Qtr 3', 'August', 29
--union all select 2026, 'Qtr 3', 'August', 30
--union all select 2026, 'Qtr 3', 'August', 31
--union all select 2026, 'Qtr 3', 'September', 1
--union all select 2026, 'Qtr 3', 'September', 2
--union all select 2026, 'Qtr 3', 'September', 3
--union all select 2026, 'Qtr 3', 'September', 4
--union all select 2026, 'Qtr 3', 'September', 5
--union all select 2026, 'Qtr 3', 'September', 6
--union all select 2026, 'Qtr 3', 'September', 7
--union all select 2026, 'Qtr 3', 'September', 8
--union all select 2026, 'Qtr 3', 'September', 9
--union all select 2026, 'Qtr 3', 'September', 10
--union all select 2026, 'Qtr 3', 'September', 11
--union all select 2026, 'Qtr 3', 'September', 12
--union all select 2026, 'Qtr 3', 'September', 13
--union all select 2026, 'Qtr 3', 'September', 14
--union all select 2026, 'Qtr 3', 'September', 15
--union all select 2026, 'Qtr 3', 'September', 16
--union all select 2026, 'Qtr 3', 'September', 17
--union all select 2026, 'Qtr 3', 'September', 18
--union all select 2026, 'Qtr 3', 'September', 19
--union all select 2026, 'Qtr 3', 'September', 20
--union all select 2026, 'Qtr 3', 'September', 21
--union all select 2026, 'Qtr 3', 'September', 22
--union all select 2026, 'Qtr 3', 'September', 23
--union all select 2026, 'Qtr 3', 'September', 24
--union all select 2026, 'Qtr 3', 'September', 25
--union all select 2026, 'Qtr 3', 'September', 26
--union all select 2026, 'Qtr 3', 'September', 27
--union all select 2026, 'Qtr 3', 'September', 28
--union all select 2026, 'Qtr 3', 'September', 29
--union all select 2026, 'Qtr 3', 'September', 30
--union all select 2026, 'Qtr 4', 'October', 1
--union all select 2026, 'Qtr 4', 'October', 2
--union all select 2026, 'Qtr 4', 'October', 3
--union all select 2026, 'Qtr 4', 'October', 4
--union all select 2026, 'Qtr 4', 'October', 5
--union all select 2026, 'Qtr 4', 'October', 6
--union all select 2026, 'Qtr 4', 'October', 7
--union all select 2026, 'Qtr 4', 'October', 8
--union all select 2026, 'Qtr 4', 'October', 9
--union all select 2026, 'Qtr 4', 'October', 10
--union all select 2026, 'Qtr 4', 'October', 11
--union all select 2026, 'Qtr 4', 'October', 12
--union all select 2026, 'Qtr 4', 'October', 13
--union all select 2026, 'Qtr 4', 'October', 14
--union all select 2026, 'Qtr 4', 'October', 15
--union all select 2026, 'Qtr 4', 'October', 16
--union all select 2026, 'Qtr 4', 'October', 17
--union all select 2026, 'Qtr 4', 'October', 18
--union all select 2026, 'Qtr 4', 'October', 19
--union all select 2026, 'Qtr 4', 'October', 20
--union all select 2026, 'Qtr 4', 'October', 21
--union all select 2026, 'Qtr 4', 'October', 22
--union all select 2026, 'Qtr 4', 'October', 23
--union all select 2026, 'Qtr 4', 'October', 24
--union all select 2026, 'Qtr 4', 'October', 25
--union all select 2026, 'Qtr 4', 'October', 26
--union all select 2026, 'Qtr 4', 'October', 27
--union all select 2026, 'Qtr 4', 'October', 28
--union all select 2026, 'Qtr 4', 'October', 29
--union all select 2026, 'Qtr 4', 'October', 30
--union all select 2026, 'Qtr 4', 'October', 31
--union all select 2026, 'Qtr 4', 'November', 1
--union all select 2026, 'Qtr 4', 'November', 2
--union all select 2026, 'Qtr 4', 'November', 3
--union all select 2026, 'Qtr 4', 'November', 4
--union all select 2026, 'Qtr 4', 'November', 5
--union all select 2026, 'Qtr 4', 'November', 6
--union all select 2026, 'Qtr 4', 'November', 7
--union all select 2026, 'Qtr 4', 'November', 8
--union all select 2026, 'Qtr 4', 'November', 9
--union all select 2026, 'Qtr 4', 'November', 10
--union all select 2026, 'Qtr 4', 'November', 11
--union all select 2026, 'Qtr 4', 'November', 12
--union all select 2026, 'Qtr 4', 'November', 13
--union all select 2026, 'Qtr 4', 'November', 14
--union all select 2026, 'Qtr 4', 'November', 15
--union all select 2026, 'Qtr 4', 'November', 16
--union all select 2026, 'Qtr 4', 'November', 17
--union all select 2026, 'Qtr 4', 'November', 18
--union all select 2026, 'Qtr 4', 'November', 19
--union all select 2026, 'Qtr 4', 'November', 20
--union all select 2026, 'Qtr 4', 'November', 21
--union all select 2026, 'Qtr 4', 'November', 22
--union all select 2026, 'Qtr 4', 'November', 23
--union all select 2026, 'Qtr 4', 'November', 24
--union all select 2026, 'Qtr 4', 'November', 25
--union all select 2026, 'Qtr 4', 'November', 26
--union all select 2026, 'Qtr 4', 'November', 27
--union all select 2026, 'Qtr 4', 'November', 28
--union all select 2026, 'Qtr 4', 'November', 29
--union all select 2026, 'Qtr 4', 'November', 30
--union all select 2026, 'Qtr 4', 'December', 1
--union all select 2026, 'Qtr 4', 'December', 2
--union all select 2026, 'Qtr 4', 'December', 3
--union all select 2026, 'Qtr 4', 'December', 4
--union all select 2026, 'Qtr 4', 'December', 5
--union all select 2026, 'Qtr 4', 'December', 6
--union all select 2026, 'Qtr 4', 'December', 7
--union all select 2026, 'Qtr 4', 'December', 8
--union all select 2026, 'Qtr 4', 'December', 9
--union all select 2026, 'Qtr 4', 'December', 10
--union all select 2026, 'Qtr 4', 'December', 11
--union all select 2026, 'Qtr 4', 'December', 12
--union all select 2026, 'Qtr 4', 'December', 13
--union all select 2026, 'Qtr 4', 'December', 14
--union all select 2026, 'Qtr 4', 'December', 15
--union all select 2026, 'Qtr 4', 'December', 16
--union all select 2026, 'Qtr 4', 'December', 17
--union all select 2026, 'Qtr 4', 'December', 18
--union all select 2026, 'Qtr 4', 'December', 19
--union all select 2026, 'Qtr 4', 'December', 20
--union all select 2026, 'Qtr 4', 'December', 21
--union all select 2026, 'Qtr 4', 'December', 22
--union all select 2026, 'Qtr 4', 'December', 23
--union all select 2026, 'Qtr 4', 'December', 24
--union all select 2026, 'Qtr 4', 'December', 25
--union all select 2026, 'Qtr 4', 'December', 26
--union all select 2026, 'Qtr 4', 'December', 27
--union all select 2026, 'Qtr 4', 'December', 28
--union all select 2026, 'Qtr 4', 'December', 29
--union all select 2026, 'Qtr 4', 'December', 30
--union all select 2026, 'Qtr 4', 'December', 31


























