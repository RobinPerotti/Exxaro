set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[ActualBudgetCosts](
			[ActualBudgetCostsID]		bigint identity(1,1) primary key,
			[Ledger]					nvarchar(2)			null,		  
			[ControllingArea]			nvarchar(4)			null,
			[CompanyCode]				nvarchar(4)			null,				
			[CostCenter]				nvarchar(10)		null,		  
			[CostCenterDescription]		nvarchar(40)		null,		  
			[CostElement]				nvarchar(10)		null,		  
			[CostElementDesciption]		nvarchar(20)		null,	  
			[Year]						nvarchar(4)			null,		  
			[ValueType]					nvarchar(2)			null,
			[Scenario]					nvarchar(6)			null,			
			[Version]					nvarchar(3)			null,	
			[ObjectNumber]				nvarchar(22)		null,
			[FunctionalArea]			nvarchar(16)		null,		  
			[Segment]					nvarchar(10)		null,		  
			[Fund]						nvarchar(10)		null,		  
			[Grant]						nvarchar(20)		null,
			[BudgetPeriod]				nvarchar(10)		null,			
			[BusTran]					nvarchar(4)			null,		  
			[ValueTypeReporting]		nvarchar(3)			null,		  
			[MeasureTypeReporting]		nvarchar(6)			null,		  
			[ValueTypeDetailReporting]	nvarchar(2)			null,		  
			[StatisticsID]				nvarchar(1)			null,		  
			[ValuationView]				nvarchar(1)			null,		  
			[DebitCredit]				nvarchar(1)			null,	
			[DebitType]					nvarchar(1)			null,				
			[Currency]					nvarchar(5)			null,		  
			[PeriodBlock]				nvarchar(3)			null,		  
			[UnitOfMeasure]				nvarchar(3)			null,		  
			[MonthShort]				nvarchar(3)			null,		  
			[Month]						nvarchar(2)			null,		  
			[Value]						numeric(28, 2)		default 0,		  
			[TimeStamp]					numeric(28, 0)		null,
			[LoadDate]					datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_actualbudgetcosts_unique_actualbudgetcostsid 
on [staging].[ActualBudgetCosts] (ActualBudgetCostsID)

create index idx_ractualbudgetcosts_object_number	
on [staging].[ActualBudgetCosts] ([ObjectNumber])				

create index idx_ractualbudgetcosts_controlling_area
on [staging].[ActualBudgetCosts] ([ControllingArea])			

create index idx_ractualbudgetcosts_cost_center
on [staging].[ActualBudgetCosts] ([CostCenter])				

create index idx_ractualbudgetcosts_cost_center_description
on [staging].[ActualBudgetCosts] ([CostCenterDescription])		

create index idx_ractualbudgetcosts_company_code	
on [staging].[ActualBudgetCosts] ([CompanyCode])				

create index idx_ractualbudgetcosts_year	
on [staging].[ActualBudgetCosts] ([Year])						

create index idx_ractualbudgetcosts_value_type	
on [staging].[ActualBudgetCosts] ([ValueType])										

create index idx_ractualbudgetcosts_scenario
on [staging].[ActualBudgetCosts] ([Scenario])	

create index idx_ractualbudgetcosts_cost_element				
on [staging].[ActualBudgetCosts] ([CostElement])				

create index idx_ractualbudgetcosts_cost_element_desciption		
on [staging].[ActualBudgetCosts] ([CostElementDesciption])		

create index idx_ractualbudgetcosts_bus_tran					
on [staging].[ActualBudgetCosts] ([BusTran])

create index idx_ractualbudgetcosts_month_short				
on [staging].[ActualBudgetCosts] ([MonthShort])

create index idx_ractualbudgetcosts_month				
on [staging].[ActualBudgetCosts] ([Month])