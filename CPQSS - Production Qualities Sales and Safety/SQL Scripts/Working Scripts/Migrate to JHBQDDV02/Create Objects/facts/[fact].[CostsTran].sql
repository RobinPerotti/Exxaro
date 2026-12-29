set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[CostsTran]
create table [fact].[CostsTran](
	[CostsTranID]					bigint identity(1,1) primary key,
	[CostTranDetID]				bigint			not null,
	[CompanyID]						bigint			not null,
	[BusinessUnitID]				bigint			not null,
	[CostCentreID]					bigint			not null,	--}
	[CostElementID]				bigint			not null,	--}	Combination Records Must Exist in 
	[CC_CE_ID]						bigint			not null,	--}
	[Client]							nvarchar(3)		null,
	[ControllingArea]				nvarchar(4)		null,
	[DocumentNumber]				nvarchar(10)	null,		-- Unique Reference
	[ObjectNumber]					nvarchar(25)	null,		
	[LedgerNumber]					nvarchar(2)		null,
	[FunctionalArea]				nvarchar(16)	null,
	[ScenarioID]					bigint			null,		--	Type (Actual, Budget ot Forecast)
	[ScenarioDetID]				bigint			null,			--	E.g.	Forecast_10
	[TranDetVersion]				nvarchar(3)		null,
	[BusinessTransaction]		nvarchar(4)		null,
	[ValueTypeReporting]			nvarchar(3)		null,
	[MeasureTypeReporting]		nvarchar(6)		null,
	[ValueTypeDetailReporting]	nvarchar(2)		null,
	[StatisticsID]					nvarchar(1)		null,
	[ValuationView]				nvarchar(1)		null,
	[DebitCredit]					nvarchar(1)		null,
	[DebitType]						nvarchar(1)		null,
	[Segment]						nvarchar(10)	null,
	[Fund]							nvarchar(10)	null,
	[Grant]							nvarchar(20)	null,
	[BudgetPeriod]					nvarchar(10)	null,
	[PeriodBlock]					int				null,
	[UnitOfMeasureID]				bigint			null,
	[GLAccount]						nvarchar(10)	null,
	[FinancialYear]				int				null,
	[FinancialPeriod]				int				null,
	[FinancialMonthShort]		nvarchar(3)		null,
	[TranDate]						datetime			null,
	[DocumentDate]					date				null,
	[DocumentYear]					int				null,
	[DocumentPeriod]				int				null,
	[ProcessingDate]				date				null,
	[SystemDate]					date				null,
	[CurrencyID]					bigint			null,
	[Amount]							decimal(28,2)	default 0,
	[Quantity]						decimal(28,2)	default 0,
	[Narration]						nvarchar(50)	null,
	[TranDetTimestamp]			numeric(28,0)	null,
	[LoadDateTime]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_costtrandet_unique_costtrandetid
on [fact].[CostsTran] ([CostTranDetID])

create nonclustered index nidx_coststran_costtrandeti
on [fact].[CostsTran] ([CostTranDetID])

create nonclustered index nidx_coststran_companyid             
on [fact].[CostsTran] ([CompanyID])

create nonclustered index nidx_coststran_businessunitid
on [fact].[CostsTran] ([BusinessUnitID])

create nonclustered index nidx_coststran_costcentreid
on [fact].[CostsTran] ([CostCentreID])

create nonclustered index nidx_coststran_costelementid         
on [fact].[CostsTran] ([CostElementID])

create nonclustered index nidx_coststran_cc_ce_id              
on [fact].[CostsTran] ([CC_CE_ID])

create nonclustered index nidx_coststran_documentnumber        
on [fact].[CostsTran] ([DocumentNumber])

create nonclustered index nidx_coststran_objectnumber          
on [fact].[CostsTran] ([ObjectNumber])

create nonclustered index nidx_coststran_scenarioid            
on [fact].[CostsTran] ([ScenarioID])

create nonclustered index nidx_coststran_scenariodetid         
on [fact].[CostsTran] ([ScenarioDetID])

create nonclustered index nidx_coststran_unitofmeasureid       
on [fact].[CostsTran] ([UnitOfMeasureID])

create nonclustered index nidx_coststran_trandate
on [fact].[CostsTran] ([TranDate])

create nonclustered index nidx_coststran_inancialyear          
on [fact].[CostsTran] ([FinancialYear])

create nonclustered index nidx_coststran_financialperiod       
on [fact].[CostsTran] ([FinancialPeriod])

create nonclustered index nidx_coststran_financialmonthshort   
on [fact].[CostsTran] ([FinancialMonthShort])

create nonclustered index nidx_fcoststran_trandate              
on [fact].[CostsTran] ([TranDate])

create nonclustered index nidx_coststran_documentdate          
on [fact].[CostsTran] ([DocumentDate])

create nonclustered index nidx_coststran_documentyear          
on [fact].[CostsTran] ([DocumentYear])

create nonclustered index nidx_coststran_documentperiod        
on [fact].[CostsTran] ([DocumentPeriod])

create nonclustered index nidx_coststran_processingdate        
on [fact].[CostsTran] ([ProcessingDate])

create nonclustered index nidx_coststran_systemdate            
on [fact].[CostsTran] ([SystemDate])

create nonclustered index nidx_coststran_currencyid            
on [fact].[CostsTran] ([CurrencyID])

create nonclustered index nidx_coststran_trandettimestamp      
on [fact].[CostsTran] ([TranDetTimestamp])








