set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[DistributionTran]
create table [fact].[DistributionTran](
	[DistributionTranID]	bigint identity(1,1) primary key,
	[DistributionRowID]	bigint				not null,
	[ControllingArea]		nvarchar(20)		null,
	[DocumentNumber]		nvarchar(50)		null,
	[ObjectNumber]			nvarchar(50)		null,
	[CompanyID]				bigint				null,
	[BusinessUnitID]		bigint				null,
	[DepartmentID]			bigint				null,
	[CostElementID]		bigint				null,
	[CostCentreID]			bigint				null,
	[CC_CE_ID]				bigint				null,
	[ScenarioID]			bigint				null,
	[FinancialYear]		int					null,
	[FinancialPeriod]		int					null,
	[DocumentDate]			date					null,
	[PostingDate]			date					null,
	[CurrencyID]			bigint				null,
	[AmountZAR]				decimal(28, 2)		default 0,
	[AmountObjCur]			decimal(28, 2)		default 0,
	[AmountTrxCur]			decimal(28, 2)		default 0,
	[Name]					nvarchar(255)		null,
	[MartLoadDate]			datetime				null,
	[MartUpdateDate]		datetime				null,
	[LoadDateTime]			datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_distributiontran_unique_distributiontranid
on [fact].[DistributionTran] ([DistributionTranID])

create nonclustered index ncidx_distributiontran_documentnumber
on [fact].[DistributionTran] ([DocumentNumber])

create nonclustered index ncidx_distributiontran_cc_ce_id
on [fact].[DistributionTran] ([CC_CE_ID])

create nonclustered index ncidx_distributiontran_companyid
on [fact].[DistributionTran] ([CompanyID])
