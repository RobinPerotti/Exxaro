
--drop table [fact].[CostingTran]
create table [fact].[CostingTran] (
			[CostingTranID]					bigint identity(1,1) primary key,
			[Client]								nvarchar(3)			null,
			[ControllingArea]					nvarchar(4)			null,
			[DocumentNumber]					nvarchar(20)		not null,
			[ObjectNumber]						nvarchar(25)		null,
			[LedgerNumber]						nvarchar(2)			null,
			[FunctionalArea]					nvarchar(16)		null,
			[CompanyID]							bigint				null,
			[BusinessUnitID]					bigint				null,
			[CostCentreID]						bigint				null,
			[CostElementID]					bigint				null,
			[CC_CE_ID]							bigint				null,
			[ScenarioID]						bigint				null,
			[ValueTypeCode]					nvarchar(3)			null,
			[TranDetVersion]					nvarchar(3)			null,
			[BusinessTransaction]			nvarchar(4)			null,
			[ValueTypeReporting]				nvarchar(3)			null,
			[MeasureTypeReporting]			nvarchar(6)			null,
			[ValueTypeDetailReporting]		nvarchar(2)			null,
			[StatisticsID]						nvarchar(1)			null,
			[ValuationView]					nvarchar(1)			null,
			[DebitCredit]						nvarchar(1)			null,
			[DebitType]							nvarchar(1)			null,
			[Segment]							nvarchar(10)		null,
			[Fund]								nvarchar(10)		null,
			[Grant]								nvarchar(20)		null,
			[BudgetPeriod]						nvarchar(10)		null,
			[PeriodBlock]						int					null,
			[UnitOfMeasureID]					bigint				null,
			[GLAccount]							nvarchar(10)		null,
			[FinancialYear]					nvarchar(4)			null,
			[FinancialPeriod]					int					null,
			[DocumentMonthShort]				nvarchar(3)			null,
			[DocumentYear]						nvarchar(4)			null,
			[DocumentPeriod]					int					null,
			[DocumentDate]						datetime				null,
			[ProcessingDate]					datetime				null,
			[SystemDate]						datetime				null,
			[CurrencyID]						bigint				null,
			[Narration]							nvarchar(255)		null,
			[TranDetTimestamp]				decimal(28,0)		null,
			[Amount]								decimal(28,2)		default 0,
			[Quantity]							decimal(28,2)		default 0,
			[LoadDate]							datetime				default getdate()
			) on [PRIMARY]
go

create unique index idx_costingtran_unique_costingtranid
on [fact].[CostingTran] ([CostingTranID])

create nonclustered index incx_costingtran_document_number
on [fact].[CostingTran] ([DocumentNumber])

create nonclustered index incx_costingtran_objectnumber
on [fact].[CostingTran] ([ObjectNumber])

create nonclustered index incx_costingtran_companyid
on [fact].[CostingTran] ([CompanyID])

create nonclustered index incx_costingtran_businessunitid
on [fact].[CostingTran] ([BusinessUnitID])

create nonclustered index incx_costingtran_costcentreid
on [fact].[CostingTran] ([CostCentreID])

create nonclustered index incx_costingtran_costelementid
on [fact].[CostingTran] ([CostElementID])

create nonclustered index incx_costingtran_cc_ce_id
on [fact].[CostingTran] ([CC_CE_ID])

create nonclustered index incx_costingtran_scenarioid
on [fact].[CostingTran] ([ScenarioID])

create nonclustered index incx_costingtran_unitofmeasureid
on [fact].[CostingTran] ([UnitOfMeasureID])

create nonclustered index incx_costingtran_financialyear
on [fact].[CostingTran] ([FinancialYear])

create nonclustered index incx_costingtran_financialperiod
on [fact].[CostingTran] ([FinancialPeriod])

create nonclustered index incx_costingtran_documentmonthshort
on [fact].[CostingTran] ([DocumentMonthShort])

create nonclustered index incx_costingtran_documentyear
on [fact].[CostingTran] ([DocumentYear])

create nonclustered index incx_costingtran_documentperiod
on [fact].[CostingTran] ([DocumentPeriod])

create nonclustered index incx_costingtran_documentdate
on [fact].[CostingTran] ([DocumentDate])

create nonclustered index incx_costingtran_currencyid
on [fact].[CostingTran] ([CurrencyID])