set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[domestic_qualities](
	[StgDomesticQualityID]		bigint identity(1,1) primary key,
	[Date]						date				not null,
	[BU]						nvarchar(100)		not null,
	[Market]					nvarchar(100)		not null,
	[CustomerNo]				varchar(50)			null,
	[Customer] 					varchar(50)			null,
	[Quality]					nvarchar(50)		null,
	[CustomerName]				nvarchar(100)		null,
	[Value]						decimal(28, 2)		default 0,
	[LoadDateTime]				datetime			default getdate(),
	[Product]					nvarchar(100)		null,
) on [PRIMARY]
go

create unique index idx_domestic_qualities_unique_StgDomesticQualityID
on [staging].[domestic_qualities] ([StgDomesticQualityID])

create nonclustered index incx_domestic_qualities_date
on [staging].[domestic_qualities] ([Date])

create nonclustered index incx_domestic_qualities_business_unit
on [staging].[domestic_qualities] ([BU])

create nonclustered index incx_domestic_qualities_market
on [staging].[domestic_qualities] ([Market])

create nonclustered index incx_domestic_qualities_customer_no
on [staging].[domestic_qualities] ([CustomerNo])

create nonclustered index incx_domestic_qualities_customer
on [staging].[domestic_qualities] ([Customer])

create nonclustered index incx_domestic_qualities_quality
on [staging].[domestic_qualities] ([Quality])

create nonclustered index incx_domestic_qualities_product
on [staging].[domestic_qualities] ([Product])


