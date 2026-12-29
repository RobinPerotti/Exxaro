set ansi_nulls on
go

set quoted_identifier on
go

create table [pending].[CSATran](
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
on [pending].[CSATran] ([CSATranID])

create nonclustered index incx_csatran_companyid
on [pending].[CSATran] ([CompanyID])

create nonclustered index incx_csatran_businessunitid
on [pending].[CSATran] ([BusinessUnitID])

create nonclustered index incx_csatran_productid
on [pending].[CSATran] ([ProductID])

create nonclustered index incx_csatran_qualitiesid
on [pending].[CSATran] ([QualitiesID])

create nonclustered index incx_csatran_coalsupplyagreementid
on [pending].[CSATran] ([CoalSupplyAgreementID])

create nonclustered index incx_csatran_marketid
on [pending].[CSATran] ([MarketID])

create nonclustered index incx_csatran_customerid
on [pending].[CSATran] ([CustomerID])


