
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [fact].[CostTran]
create table [fact].[CostTran](
	[CostTranID]						bigint identity(1,1) primary key,
	[CostTranDetID]					bigint				null,
	[CompanyID]							bigint				null,
	[BusinessUnitID]					bigint				null,
	[CC_CE_ID]							bigint				null,
	[CostCentreID]						bigint				null,
	[CostElementID]					bigint				null,	
	[ScenarioID]						bigint				null,
	[UnitOfMeasureID]             bigint				null,
	[CurrencyID]						bigint				null,
	[CostTranDate]						date					null,		-- first of Financial Year Financial Period
	[DocumentDate]                date					null,
	[ProcessingDate]              date					null,
	[SystemDate]                  date					null,
	[FinancialYear]               int					null,
	[FinancialPeriod]             int					null,
	[Client]                      nvarchar(3)			null,
	[ControllingArea]             nvarchar(4)			null,
	[DocumentNumber]              nvarchar(10)		null,
	[ObjectNumber]                nvarchar(25)		null,
	[LedgerNumber]                nvarchar(2)			null,
	[FunctionalArea]              nvarchar(16)		null,
	[TranDetVersion]              nvarchar(3)			null,
	[BusinessTransaction]         nvarchar(4)			null,
	[ValueTypeReporting]          nvarchar(3)			null,
	[MeasureTypeReporting]        nvarchar(6)			null,
	[ValueTypeDetailReporting]    nvarchar(2)			null,
	[StatisticsID]                nvarchar(1)			null,
	[ValuationView]               nvarchar(1)			null,
	[DebitCredit]                 nvarchar(1)			null,
	[DebitType]                   nvarchar(1)			null,
	[Segment]                     nvarchar(10)		null,
	[Fund]                        nvarchar(10)		null,
	[Grant]                       nvarchar(20)		null,
	[BudgetPeriod]                nvarchar(10)		null,
	[PeriodBlock]                 int					null,
	[GLAccount]                   nvarchar(10)		null,
	[YYYYMM]								int					null,
	[Amount]                      decimal(28, 2)		default 0,
	[Actual]                      decimal(28, 2)		default 0,
	[Budget]                      decimal(28, 2)		default 0,
	[Forecast]                    decimal(28, 2)		default 0,
	[Quantity]                    decimal(28, 2)		default 0,
	[Narration]							nvarchar(255)		null,
	[TranDetTimestamp]				numeric(28,0)		null,
	[LoadDateTime]						datetime				null,
)

create unique index idx_costtran_unique_costtranid
on [fact].[CostTran] ([CostTranID])

create nonclustered index incx_costtran_costtrandetid
on [fact].[CostTran] ([CostTranDetID])

create nonclustered index incx_costtran_documentnumber
on [fact].[CostTran] ([DocumentNumber])

create nonclustered index incx_costtran_objectnumber
on [fact].[CostTran] ([ObjectNumber])  

create nonclustered index incx_costtran_ledgernumber
on [fact].[CostTran] ([LedgerNumber])  

create nonclustered index incx_costtran_functionalarea
on [fact].[CostTran] ([FunctionalArea])

create nonclustered index incx_costtran_scenarioid
on [fact].[CostTran] ([ScenarioID])			

create nonclustered index incx_costtran_financialyear
on [fact].[CostTran] ([FinancialYear])

create nonclustered index incx_costtran_financialperiod
on [fact].[CostTran] ([FinancialPeriod])

create nonclustered index incx_costtran_costtrandate
on [fact].[CostTran] ([CostTranDate])

create nonclustered index incx_costtran_documentdate
on [fact].[CostTran] ([DocumentDate])  

create nonclustered index incx_costtran_processingdate
on [fact].[CostTran] ([ProcessingDate])

create nonclustered index incx_costtran_systemdate
on [fact].[CostTran] ([SystemDate])        

create nonclustered index incx_costtran_amount
on [fact].[CostTran] ([Amount])

create nonclustered index incx_costtran_narration
on [fact].[CostTran] ([Narration])    

create nonclustered index incx_costtran_companyid
on [fact].[CostTran] ([CompanyID])	

create nonclustered index incx_costtran_businessunitid
on [fact].[CostTran] ([BusinessUnitID])				

create nonclustered index incx_costtran_cc_ce_id
on [fact].[CostTran] ([CC_CE_ID])	

create nonclustered index incx_costtran_costcentreid
on [fact].[CostTran] ([CostCentreID])	

create nonclustered index incx_costtran_costelementid
on [fact].[CostTran] ([CostElementID])	

create nonclustered index incx_costtran_trandettimestamp
on [fact].[CostTran] ([TranDetTimestamp])	

		



	



		
