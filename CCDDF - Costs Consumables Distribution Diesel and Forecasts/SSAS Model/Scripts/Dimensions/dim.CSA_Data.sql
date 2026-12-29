set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[CSA_Data](
	[CSADataID]					bigint identity(1,1) primary key,
	[CompanyID]					bigint				not null,
	[BusinessUnitID]			bigint				not null,
	[ProductID]					bigint				null,
	[QualitiesID]				bigint				null,
	[CoalSupplyAgreementID]	bigint				null,
	[MarketID]					bigint				null,
	[CustomerID]				bigint				null,
	[Amount]						decimal(18, 2)		default 0,
	[SourceLoadDateTime]		datetime				null,
	[SourceRowHash]			binary(32)			not null,
	[LoadDate]					datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_csa_data_unique_csadataid
on [dim].[CSA_Data] ([CSADataID])

create nonclustered index incx_csa_data_companyid
on [dim].[CSA_Data] ([CompanyID])

create nonclustered index incx_csa_data_businessunitid
on [dim].[CSA_Data] ([BusinessUnitID])

create nonclustered index incx_csa_data_productid
on [dim].[CSA_Data] ([ProductID])

create nonclustered index incx_csa_data_qualitiesid
on [dim].[CSA_Data] ([QualitiesID])

create nonclustered index incx_csa_data_coalsupplyagreementid
on [dim].[CSA_Data] ([CoalSupplyAgreementID])

create nonclustered index incx_csa_data_marketid
on [dim].[CSA_Data] ([MarketID])

create nonclustered index incx_csa_data_customerid
on [dim].[CSA_Data] ([CustomerID])


--INSERT INTO [dim].[CSA_Data]
--           ([CompanyID]
--           ,[BusinessUnitID]
--           ,[ProductID]
--           ,[QualitiesID]
--           ,[CoalSupplyAgreementID]
--           ,[MarketID]
--           ,[CustomerID]
--           ,[Amount]
--           ,[SourceLoadDateTime]
--           ,[SourceRowHash]
--           ,[LoadDate])
--SELECT       [CompanyID]
--            ,[BusinessUnitID]
--            ,[ProductID]
--            ,[QualitiesID]
--            ,[CoalSupplyAgreementID]
--            ,[MarketID]
--            ,[CustomerID]
--            ,[Amount]
--            ,[SourceLoadDateTime]
--            ,[SourceRowHash]
--            ,[LoadDate]
--  from      [fact].[CSATran] (nolock)
