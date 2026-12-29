set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[MarketSementTrader]
--drop table [dim].[MarketSementCustomer]
create table [dim].[MarketSementTrader](
	[MktSegTraderID]		bigint identity(1,1) primary key,
	[TraderCode]			nvarchar(50)		null,
	[CustomerName]			nvarchar(255)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_customer_unique_customerid 
on [dim].[Customer] ([CustomerID])

create nonclustered index ncidx_customer_customer_code
on [dim].[Customer] ([CustomerCode])

create nonclustered index ncidx_customer_customer_name
on [dim].[Customer] ([CustomerName])


--insert into [dim].[Customer](
--[CustomerCode], [CustomerName])
--select 'ESK', 'Eskom'
--union all select 'MAT', 'Matimba'
--union all select 'MED', 'Medupi'
--union all select 'OTH', 'Other'

