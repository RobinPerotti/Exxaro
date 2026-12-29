set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Currency]
create table [dim].[Currency](
	[CurrencyID]			bigint identity(1,1) primary key,
	[CurrencyCode]			nvarchar(10)		null,
	[CurrencyDescription]	nvarchar(255)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_currency_unique_currencyid 
on [dim].[Currency] ([CurrencyID])

create nonclustered index incx_currency_unique_currencycode 
on [dim].[Currency] ([CurrencyID])

