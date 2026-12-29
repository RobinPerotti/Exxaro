
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [staging].[CostingRawData]
create table [staging].[CostingRawData](
	[CostingRawDataID]				bigint identity(1,1) primary key,
	[Client]								nvarchar(3) 	null,										
	[ControllingArea]					nvarchar(4) 	null,										
	[LedgerNumber]						nvarchar(10) 	null,							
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
	[CompanyCode]						nvarchar(4)		null,							
	[CostCentreCode]					nvarchar(20)	null,							
	[CostElementCode]					nvarchar(20)	null,													
	[FinancialYear]					int				null,							
	[FinancialPeriod]					int				null,							
	[DocumentYear]						int				null,							
	[DocumentPeriod]					int				null,							
	[DocumentDate]						date				null,													
	[ProcessingDate]					date				null,							
	[SystemDate]						date				null,							
	[GLAccount]							nvarchar(10)	null,	
	[DocumentNumber]					nvarchar(10)	null,	
	[ObjectNumber]						nvarchar(25)	null,	
	[Scenario]							nvarchar(20)	null,							
	[ScenarioDet]						nvarchar(20)	null,
	[UnitOfMeasureCode]				nvarchar(50)	null,
	[CurrencyCode]						nvarchar(5)		null,
	[Amount]								decimal(28,2)	default 0,
	[Quantity]							decimal(28,2)	default 0,
	[Narration]							nvarchar(255)	null,
	[Grouping]							nvarchar(20)	null,
	[SourceTables]						nvarchar(255)	null,
	[TranDetTimestamp]				numeric(28,0)	null,
	[LoadDateTime]						datetime			default getdate(),
) ON [PRIMARY]
GO

create unique index idx_costingrawdata_unique_costingrawdataid 
on [staging].[CostingRawData] ([CostingRawDataID])																									
																										
create nonclustered index ncx_costingrawdata_companycode			
on [staging].[CostingRawData]([CompanyCode])	

create nonclustered index ncx_costingrawdata_costcentrecode		
on [staging].[CostingRawData]([CostCentreCode])	

create nonclustered index ncx_costingrawdata_costelementtcode		
on [staging].[CostingRawData]([CostElementCode])	

create nonclustered index ncx_costingrawdata_financialyear
on [staging].[CostingRawData]([FinancialYear])	

create nonclustered index ncx_costingrawdata_financialperiod		
on [staging].[CostingRawData]([FinancialPeriod])	

