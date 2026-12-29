set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[domestic_qualities](
	[Domestic_QualitiesID]	bigint identity(1,1) primary key,
	[Date]						date					not null,
	[BU]							nvarchar(100)		not null,
	[Market]						nvarchar(100)		not null,
	[CustomerNo]				varchar(50)			null,
	[Customer]					varchar(50)			null,
	[Quality]					nvarchar(50)		null,
	[CustomerName]				nvarchar(100)		null,
	[Value]						decimal(28, 2)		null,
	[LoadDateTime]				datetime				null,
	[Product]					nvarchar(100)		null,
) on [PRIMARY]
go

create unique index idx_domestic_qualities_unique_domestic_qualitiesid
on [staging].[domestic_qualities] ([Domestic_QualitiesID])

create nonclustered index incx_domestic_qualities_date
on [staging].[domestic_qualities] ([Date])

create nonclustered index incx_domestic_qualities_businessunit
on [staging].[domestic_qualities] ([BU])
