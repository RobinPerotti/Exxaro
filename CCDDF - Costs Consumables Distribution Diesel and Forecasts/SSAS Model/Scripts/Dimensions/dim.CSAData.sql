set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[CSAData]
create table [dim].[CSAData](
	[CSADataID]					bigint identity(1,1) primary key,
	[BusinessUnit]				nvarchar(50)		not null,
	[Product]					nvarchar(20)		null,
	[ProductName]				nvarchar(255)		null,
	[Market]						nvarchar(100)		null,
	[Quality]					nvarchar(100)		null,
	[QualityDescription]		nvarchar(255)		null,
	[CustomerCode]				nvarchar(50)		null,
	[CustomerName]				nvarchar(200)		null,
	[ContractualAgreement]	nvarchar(200)		null,
	[Amount]						decimal(28, 2)		default 0,
	[SourceLoadDateTime]		datetime				null,
	[LoadDate]					datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_csadata_unique_csadataid
on [dim].[CSAData] ([CSADataID])

create nonclustered index incx_csadata_businessunit
on [dim].[CSAData] ([BusinessUnit])

create nonclustered index incx_csadata_product
on [dim].[CSAData] ([Product])

create nonclustered index incx_csadata_productname
on [dim].[CSAData] ([ProductName])

create nonclustered index incx_csadata_market
on [dim].[CSAData] ([Market])

create nonclustered index incx_csadata_quality
on [dim].[CSAData] ([Quality])

create nonclustered index incx_csadata_quality_description
on [dim].[CSAData] ([QualityDescription])

create nonclustered index incx_csadata_customercode
on [dim].[CSAData] ([CustomerCode])

create nonclustered index incx_csadata_customername
on [dim].[CSAData] ([CustomerName])

create nonclustered index incx_csadata_contractualagreement
on [dim].[CSAData] ([ContractualAgreement])


