set ansi_nulls on
go

set quoted_identifier on
go

create table   [dim].[Product](
					[ProductID]									bigint identity(1,1) primary key,
					[SK_DimProduct]							bigint					not null,
					[SK_DimBusinessUnit]				bigint					not null,
					[BK_ProductId]							bigint					null,
					[Name]											nvarchar(30)		null,
					[Code]											nvarchar(15)		null,
					[ColorCode]									nvarchar(10)		null,
					[StandardTemperature]				decimal(28,2)		default 0,
					[StandardDensity]						decimal(28,2)		default 0,
					[ApiCode]										bigint					null,		
					[StartDate]									datetime				null,
					[EndDate]										datetime				null,
					[IsCurrent]									bit							null,
					[LoadDate]									datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_product_unique_productid
on [dim].[Product] ([ProductID])

create nonclustered index incx_product_sk_dimproduct                               
on [dim].[Product] ([SK_DimProduct]) 

create nonclustered index incx_product_name                              
on [dim].[Product] ([Name]) 

create nonclustered index incx_product_code                             
on [dim].[Product] ([Code]) 