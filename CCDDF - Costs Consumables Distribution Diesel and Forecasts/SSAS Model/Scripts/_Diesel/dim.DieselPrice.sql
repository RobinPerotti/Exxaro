set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[DieselPrice](
					[DieselPriceID]								bigint identity(1,1) primary key,
					[SK_DimDieselPrice]						bigint					not null,
					[Year]												int							null,
					[Budget]											decimal(18, 2)	default 0,
					[Actual]											decimal(18, 2)	default 0,
					[LoadDate]										datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_controller_unique_dieselpriceid
on [dim].[DieselPrice] ([DieselPriceID])

create nonclustered index incx_controller_sk_dimdieselprice                                      
on [dim].[DieselPrice] ([SK_DimDieselPrice]) 

