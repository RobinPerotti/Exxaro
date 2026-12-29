USE [RDM_Finance]
go
set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[DistributionTran]
create table [fact].[DistributionTran](
	[DistributionTranID]		bigint identity(1,1) primary key,
	[Name]						nvarchar(50)			null,
	[DocumentNumber]			nvarchar(20)			null,
	[TranDate]					datetime					null,
	[DocumentDate]				datetime					null,
	[PostingDate]				datetime					null,
	[ObjectNumber]				nvarchar(20)			null,
	[ControllingArea]			nvarchar(20)			null,
	[CurrencyID]				bigint					null,
	[CompanyID]					bigint					null,
	[BusinessUnitID]			bigint					null,
	[DepartmentID]				bigint					null,
	[CostCentreID]				bigint					null,
	[CostElementID]			bigint					null,
	[CC_CE_ID]					bigint					null,
	[ScenarioID]				bigint					null,
	[FinancialYear]			int						null,
	[FinancialPeriod]			int						null,
	[Amount]						decimal(28, 2)			default 0,
	[MartLoadDate]				datetime					default getdate(),
	[MartUpdateDate]			datetime					null,
	[LoadDateTime]				datetime					default getdate(),
) on [PRIMARY]
go

create unique index idx_distributiontran_unique_distributiontranid
on [fact].[DistributionTran] ([DistributionTranID])

create nonclustered index incx_distributiontran_businessunitid
on [fact].[DistributionTran] ([BusinessUnitID])

create nonclustered index incx_distributiontran_cc_ce_id
on [fact].[DistributionTran] ([CC_CE_ID])

create nonclustered index incx_distributiontran_companyid
on [fact].[DistributionTran] ([CompanyID])

create nonclustered index incx_distributiontran_costcentreid
on [fact].[DistributionTran] ([CostCentreID])

create nonclustered index incx_distributiontran_costelementid
on [fact].[DistributionTran] ([CostElementID])

create nonclustered index incx_distributiontran_currencyid
on [fact].[DistributionTran] ([CurrencyID])

create nonclustered index incx_distributiontran_documentnumber
on [fact].[DistributionTran] ([DocumentNumber])

create nonclustered index incx_distributiontran_name
on [fact].[DistributionTran] ([Name])

create nonclustered index incx_distributiontran_objectnumber
on [fact].[DistributionTran] ([ObjectNumber])

create nonclustered index incx_distributiontran_scenarioid
on [fact].[DistributionTran] ([ScenarioID])

--SELECT		[Name], DocumentNumber, cast(DocumentDate as datetime) [TranDate], DocumentDate, PostingDate, ObjectNumber, ControllingArea, CurrencyID, CompanyID, BusinessUnitID, DepartmentID, CostCentreID, CostElementID, CC_CE_ID, ScenarioID, [Year] [FinancialYear], [Month] [FinancialPeriod], Amount, MartLoadDate, 
--            MartUpdateDate, LoadDate [LoadDateTime]
--into			#Dist
--FROM			fact.DistributionTran (nolock)

--insert into fact.DistributionTran
--				([Name], DocumentNumber, [TranDate], DocumentDate, PostingDate, ObjectNumber, ControllingArea, CurrencyID, CompanyID, BusinessUnitID, DepartmentID, CostCentreID, CostElementID, CC_CE_ID, ScenarioID, [FinancialYear], [FinancialPeriod], Amount, MartLoadDate, 
--            MartUpdateDate, [LoadDateTime])
--select		[Name], DocumentNumber, [TranDate], DocumentDate, PostingDate, ObjectNumber, ControllingArea, CurrencyID, CompanyID, BusinessUnitID, DepartmentID, CostCentreID, CostElementID, CC_CE_ID, ScenarioID, [FinancialYear], [FinancialPeriod], Amount, MartLoadDate, 
--            MartUpdateDate, [LoadDateTime]
--from			#Dist