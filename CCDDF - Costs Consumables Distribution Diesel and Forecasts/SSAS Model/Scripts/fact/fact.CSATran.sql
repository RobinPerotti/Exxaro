set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[CSATran](
	[CSATranID]				bigint identity(1,1) primary key,
	[CompanyID]				bigint				not null,
	[BusinessUnitID]		bigint				not null,
	[ProductID]				bigint				null,
	[QualitiesID]			bigint				null,
	[CoalSupplyAgreementID]	bigint				null,
	[MarketID]				bigint				null,
	[CustomerID]			bigint				null,
	[Amount]				decimal(18, 2)		default 0,
	[SourceLoadDateTime]	datetime			null,
	[SourceRowHash]			binary(32)			not null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_csatran_unique_csatranid
on [fact].[CSATran] ([CSATranID])

create nonclustered index incx_csatran_companyid
on [fact].[CSATran] ([CompanyID])

create nonclustered index incx_csatran_businessunitid
on [fact].[CSATran] ([BusinessUnitID])

create nonclustered index incx_csatran_productid
on [fact].[CSATran] ([ProductID])

create nonclustered index incx_csatran_qualitiesid
on [fact].[CSATran] ([QualitiesID])

create nonclustered index incx_csatran_coalsupplyagreementid
on [fact].[CSATran] ([CoalSupplyAgreementID])

create nonclustered index incx_csatran_marketid
on [fact].[CSATran] ([MarketID])

create nonclustered index incx_csatran_customerid
on [fact].[CSATran] ([CustomerID])


