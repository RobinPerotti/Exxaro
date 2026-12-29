set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Trend]
create table [dim].[Trend](
	[TrendID]				bigint identity(1,1) primary key,
	[TrendCode]				nvarchar(50)		null,
	[Trend]					nvarchar(255)		null,
	[LoadDate]				datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_trend_unique_trendid 
on [dim].[Trend] ([TrendID])

create nonclustered index ncidx_trend_trend_code
on [dim].[Trend] ([TrendCode])

create nonclustered index ncidx_trend_trend
on [dim].[Trend] ([Trend])


--insert into [dim].[Category](
--[CategoryCode], [CategoryName])
--select 'MIN', 'Mining'
--union all select 'PRD', 'Production'

insert into dim.Trend([TrendCode], [Trend])
select				'NC', 'NO CHANGE'
union all select	'UP', 'UP'
union all select	'DN', 'DOWN'

select * from dim.Trend


