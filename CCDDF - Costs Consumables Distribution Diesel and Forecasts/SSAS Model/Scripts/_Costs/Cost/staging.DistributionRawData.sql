set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[DistributionRawData]
create table [staging].[DistributionRawData](
	[DistributionRowID]	bigint identity(1,1) primary key,
	[Name]					nvarchar(255)		null,
	[DocumentNumber]		nvarchar(50)		null,
	[ObjectNumber]			nvarchar(50)		null,
	[Currency]				nvarchar(10)		null,
	[ControllingArea]		nvarchar(20)		null,
	[CompanyCode]			nvarchar(20)		null,
	[Department]			nvarchar(100)		null,
	[CostElement]			nvarchar(50)		null,
	[CostElementName]		nvarchar(100)		null,
	[CostCentre]			nvarchar(50)		null,
	[CostCentreName]		nvarchar(100)		null,
	[Scenario]				nvarchar(20)		null,
	[Year]					int					null,
	[Month]					int					null,
	[DocumentDate]			date					null,
	[PostingDate]			date					null,
	[Amount]					decimal(28,2)		default 0,
	[MartLoadDate]			datetime				default getdate(),
	[MartUpdateDate]		datetime				null,
	[LoadDate]				datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_distributionrawdata_unique_distributionrowid
on [staging].[DistributionRawData] ([DistributionRowID])

create nonclustered index incx_distributionrawdata_name
on [staging].[DistributionRawData] ([Name])

create nonclustered index incx_distributionrawdata_documentnumber
on [staging].[DistributionRawData] ([DocumentNumber])

create nonclustered index incx_distributionrawdata_currency
on [staging].[DistributionRawData] ([Currency])

create nonclustered index incx_distributionrawdata_objectnumber
on [staging].[DistributionRawData] ([ObjectNumber])

create nonclustered index incx_distributionrawdata_costelement
on [staging].[DistributionRawData] ([CostElement])

create nonclustered index incx_distributionrawdata_costcentre
on [staging].[DistributionRawData] ([CostCentre])

create nonclustered index incx_distributionrawdata_companycode
on [staging].[DistributionRawData] ([CompanyCode])