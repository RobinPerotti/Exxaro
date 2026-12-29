set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[ActualBudgetCostsStg](
			[ActualBudgetCostsStgID]	bigint identity(1,1) primary key,
			[Ledger]					nvarchar(2)			null,					
			[ObjectNumber]				nvarchar(22)		null,					
			[Year]						nvarchar(4)			null,					
			[ValueType]					nvarchar(2)			null,					
			[Version]					nvarchar(3)			null,					
			[CostElement]				nvarchar(10)		null,					
			[BusTran]					nvarchar(4)			null,					
			[ValueTypeReporting]		nvarchar(3)			null,					
			[MeasureTypeReporting]		nvarchar(6)			null,					
			[ValueTypeDetailReporting]	nvarchar(2)			null,					
			[StatisticsID]				nvarchar(1)			null,					
			[ValuationView]				nvarchar(1)			null,					
			[DebitCredit]				nvarchar(1)			null,					
			[Currency]					nvarchar(5)			null,					
			[PeriodBlock]				nvarchar(3)			null,					
			[UnitOfMeasure]				nvarchar(3)			null,					
			[MonthShort]				nvarchar(3)			null,					
			[Month]						int					null,					
			[Value]						numeric(28, 2)		default 0,				
			[Scenario]					nvarchar(8)			null,					
			[DebitType]					nvarchar(1)			null,					
			[TimeStamp]					numeric(28, 0)		null,					
			[CompanyCode]				nvarchar(4)			null,					
			[FunctionalArea]			nvarchar(16)		null,					
			[Segment]					nvarchar(10)		null,					
			[Fund]						nvarchar(10)		null,					
			[Grant]						nvarchar(20)		null,					
			[BudgetPeriod]				nvarchar(10)		null,					
			[LoadDate]					datetime			default getdate()		
) on [PRIMARY]
go

create unique index idx_actualbudgetcostsstg_unique_actualbudgetcostsstg_id 
on [staging].[ActualBudgetCostsStg] (ActualBudgetCostsStgID)

create index idx_actualbudgetcostsstg_ledger	
on [staging].[ActualBudgetCostsStg] ([Ledger])

create index idx_actualbudgetcostsstg_object_number		
on [staging].[ActualBudgetCostsStg] ([ObjectNumber])

create index idx_actualbudgetcostsstg_year	
on [staging].[ActualBudgetCostsStg] ([Year])

create index idx_actualbudgetcostsstg_value_type	
on [staging].[ActualBudgetCostsStg] ([ValueType])

create index idx_actualbudgetcostsstg_version		
on [staging].[ActualBudgetCostsStg] ([Version])

create index idx_actualbudgetcostsstg_cost_element		
on [staging].[ActualBudgetCostsStg] ([CostElement])

create index idx_actualbudgetcostsstg_bus_tran	
on [staging].[ActualBudgetCostsStg] ([BusTran])

create index idx_actualbudgetcostsstg_company_code
on [staging].[ActualBudgetCostsStg] ([CompanyCode])

create index idx_actualbudgetcostsstg_functional_area
on [staging].[ActualBudgetCostsStg] ([FunctionalArea])

create index idx_actualbudgetcostsstg_segmemt
on [staging].[ActualBudgetCostsStg] ([Segment])
				
					
















