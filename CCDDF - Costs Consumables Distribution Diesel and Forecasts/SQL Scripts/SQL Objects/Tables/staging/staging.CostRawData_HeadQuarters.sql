
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [staging].[CostRawData_HeadQuarters]
create table [staging].[CostRawData_HeadQuarters](
	[CostRawDataHQID]					bigint identity(1,1) primary key,
	[Client]								nvarchar(3) 	null,
	[ControllingArea]					nvarchar(4) 	null,
	[LedgerNumber]						nvarchar(2) 	null,
	[FunctionalArea]					nvarchar(16)	null,
	[ValueTypeCode]					nvarchar(2)		null,
	[TranDetVersion]					nvarchar(3)		null,
	[BusinessTransaction]			nvarchar(4)		null,
	[ValueTypeReporting]				nvarchar(3)		null,
	[MeasureTypeReporting]			nvarchar(6)		null,
	[ValueTypeDetailReporting]		nvarchar(2)		null,
	[StatisticsID]						nvarchar(1)		null,
	[ValuationView]					nvarchar(1)		null,
	[DebitCredit]						nvarchar(1)		null,
	[DebitType]							nvarchar(1)		null,
	[Segment]							nvarchar(10)	null,
	[Fund]								nvarchar(10)	null,
	[Grant]								nvarchar(20)	null,
	[BudgetPeriod]						nvarchar(10)	null,
	[PeriodBlock]						int				null,
	[GLAccount]							nvarchar(10)	null,
	[DocumentNumber]					nvarchar(10)	null,
	[ObjectNumber]						nvarchar(25)	null,
	[CompanyCode]						nvarchar(4)		null,
	[BusinessUnitCode]				nvarchar(4)		null,
	[CostCentre]						nvarchar(50)	null,
	[CostCentreName]					nvarchar(255)	null,
	[CostElement]						nvarchar(50)	null,
	[CostElementName]					nvarchar(255)	null,
	[CC_CE_Code]						nvarchar(100)	null,
	[FinancialYear]					int				null,
	[FinancialPeriod]					int				null,
	[DocumentYear]						int				null,
	[DocumentPeriod]					int				null,
	[DocumentDate]						date				null,
	[CostTranDate]						date				null,
	[ProcessingDate]					date				null,
	[SystemDate]						date				null,
	[Scenario]							nvarchar(20)	null,
	[ScenarioDet]						nvarchar(20)	null,
	[UnitOfMeasure]					nvarchar(50)	null,
	[Currency]							nvarchar(5)		null,
	[Amount]								decimal(28,2)	default 0,
	[Quantity]							decimal(28,2)	default 0,
	[Narration]							nvarchar(255)	null,
	[Grouping]							nvarchar(20)	null,
	[SourceTables]						nvarchar(255)	null,
	[TranDetTimestamp]				numeric(28,0)	null,
	[LoadDateTime]						datetime			default getdate(),
) ON [PRIMARY]
GO


CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_businessunitcode] 
ON [staging].[CostRawData_HeadQuarters]([BusinessUnitCode])

CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_companycode] 
ON [staging].[CostRawData_HeadQuarters]([CompanyCode])

CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_costcentre] 
ON [staging].[CostRawData_HeadQuarters]([CostCentre])

CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_costelement] 
ON [staging].[CostRawData_HeadQuarters]([CostElement])

CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_costtrandate] 
ON [staging].[CostRawData_HeadQuarters]([CostTranDate])

CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_documentdate] 
ON [staging].[CostRawData_HeadQuarters]([DocumentDate])

CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_documentnumber] 
ON [staging].[CostRawData_HeadQuarters]([DocumentNumber])

CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_financialperiod] 
ON [staging].[CostRawData_HeadQuarters]([FinancialPeriod])

CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_financialyear] 
ON [staging].[CostRawData_HeadQuarters]([FinancialYear])

CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_objectnumber] 
ON [staging].[CostRawData_HeadQuarters]([ObjectNumber])

CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_scenario] 
ON [staging].[CostRawData_HeadQuarters]([Scenario])

CREATE NONCLUSTERED INDEX [incx_costrawdata_HeadQuarters_valuetypecode] 
ON [staging].[CostRawData_HeadQuarters]([ValueTypeCode])

