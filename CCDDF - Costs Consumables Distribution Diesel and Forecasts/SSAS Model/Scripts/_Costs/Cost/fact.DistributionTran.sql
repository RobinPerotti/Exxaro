USE [RDM_Finance]
GO

/****** Object:  Table [fact].[DistributionTran]    Script Date: 2026/10/21 00:40:09 ******/
set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[DistributionTran]
create table [fact].[DistributionTran](
	[DistributionTranID]		bigint identity(1,1) primary key,
	[Name]						nvarchar(50)	null,
	[DocumentNumber]			nvarchar(20)	null,
	[DocumentDate]				datetime			null,
	[PostingDate]				datetime			null,
	[ObjectNumber]				nvarchar(20)	null,
	[ControllingArea]			nvarchar(20)	null,
	[CurrencyID]				bigint			null,
	[CompanyID]					bigint			null,
	[BusinessUnitID]			bigint			null,
	[DepartmentID]				bigint			null,
	[CostCentreID]				bigint			null,
	[CostElementID]			bigint			null,
	[CC_CE_ID]					bigint			null,
	[ScenarioID]				bigint			null,
	[Year]						int				null,
	[Month]						int				null,
	[Amount]						decimal(28, 2) default 0,
	[MartLoadDate]				datetime			default getdate(),
	[MartUpdateDate]			datetime			null,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_distributiontran_unique_distributiontranid
on [fact].[DistributionTran] ([DistributionTranID])

create nonclustered index incx_distributiontran_name
on [fact].[DistributionTran] ([Name])

create nonclustered index incx_distributiontran_documentnumber
on [fact].[DistributionTran] ([DocumentNumber])

create nonclustered index incx_distributiontran_currency
on [fact].[DistributionTran] ([CurrencyID])

create nonclustered index incx_distributiontran_objectnumber
on [fact].[DistributionTran] ([ObjectNumber])

create nonclustered index incx_distributiontran_costelement
on [fact].[DistributionTran] ([CostElementID])

create nonclustered index incx_distributiontran_costcentre
on [fact].[DistributionTran] ([CostCentreID])

create nonclustered index incx_distributiontran_companyid
on [fact].[DistributionTran] ([CompanyID])

create nonclustered index incx_distributiontran_businessunitid
on [fact].[DistributionTran] ([BusinessUnitID])

create nonclustered index incx_distributiontran_cc_ce_id
on [fact].[DistributionTran] ([CC_CE_ID])

create nonclustered index incx_distributiontran_scenarioid
on [fact].[DistributionTran] ([ScenarioID])
