set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Market]
create table [dim].[Market](
	[MarketID]				bigint identity(1,1) primary key,
	[MarketCode]			nvarchar(50)		not null,
	[MarketName]			nvarchar(255)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_market_unique_marketid 
on [dim].[Market] ([MarketID])

create nonclustered index ncidx_market_market_code
on [dim].[Market] ([MarketCode])

create nonclustered index ncidx_market_market_name
on [dim].[Market] ([MarketName])


--insert into [dim].[Market](
--[MarketCode], [MarketName])
--select 'DOM', 'Domestic'
--union all select 'EXP',		'Export'

