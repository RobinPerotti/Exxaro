
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [staging].[CostRawData_CoalMine]
create table [staging].[CostRawData_CoalMine](
	[CostRawDataCMID]					bigint identity(1,1) primary key,
	[CostRawDataID]					bigint			null,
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


CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_businessunitcode] 
ON [staging].[CostRawData_CoalMine]([BusinessUnitCode])

CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_companycode] 
ON [staging].[CostRawData_CoalMine]([CompanyCode])

CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_costcentre] 
ON [staging].[CostRawData_CoalMine]([CostCentre])

CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_costelement] 
ON [staging].[CostRawData_CoalMine]([CostElement])

CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_costtrandate] 
ON [staging].[CostRawData_CoalMine]([CostTranDate])

CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_documentdate] 
ON [staging].[CostRawData_CoalMine]([DocumentDate])

CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_documentnumber] 
ON [staging].[CostRawData_CoalMine]([DocumentNumber])

CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_financialperiod] 
ON [staging].[CostRawData_CoalMine]([FinancialPeriod])

CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_financialyear] 
ON [staging].[CostRawData_CoalMine]([FinancialYear])

CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_objectnumber] 
ON [staging].[CostRawData_CoalMine]([ObjectNumber])

CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_scenario] 
ON [staging].[CostRawData_CoalMine]([Scenario])

CREATE NONCLUSTERED INDEX [incx_costrawdata_coalmine_valuetypecode] 
ON [staging].[CostRawData_CoalMine]([ValueTypeCode])

