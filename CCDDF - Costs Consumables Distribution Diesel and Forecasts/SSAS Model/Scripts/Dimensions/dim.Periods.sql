set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Periods]
create table [dim].[Periods](
	[PeriodID]				bigint identity(1,1) primary key,
	[PeriodCode]			nvarchar(50)		not null,
	[PeriodDescription]		nvarchar(255)		null,
	[PeriodStart]			datetime			null,
	[PeriodEnd]				datetime			null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_Periods_unique_Periodid 
on [dim].[Periods] ([PeriodID])

create nonclustered index ncidx_Periods_period_code
on [dim].[Periods] ([PeriodCode])

create nonclustered index ncidx_Periods_period_description
on [dim].[Periods] ([PeriodDescription])


--insert into [dim].[Category](
--[CategoryCode], [CategoryName])
--select 'MIN', 'Mining'
--union all select 'PRD', 'Production'


