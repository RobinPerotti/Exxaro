set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[ActBudCostStg]
create table [staging].[ActBudCostStg](
			[ActBudCostStgID]						bigint identity(1,1) primary key,
			[Ledger]								nvarchar(2)		null,
			[ControllingArea]						nvarchar(4)		null,
			[CompanyCode]							nvarchar(4)		null,
			[CompanyCodeFromSource]					nvarchar(4)		null,
			[CostCenter]							nvarchar(10)	null,
			[CostCenterDescription]					nvarchar(20)	null,
			[TransactionType]						nvarchar(2)		null,
			[ControllingArea_From_ObjectNumber]		nvarchar(4)		null,
			[CompanyFromObjectNumber]				nvarchar(2)		null,
			[CostElement]							nvarchar(10)	null,
			[CostElementDescription]				nvarchar(40)	null,
			[FinYear]								nvarchar(4)		null,
			[ValueType]								nvarchar(2)		null,
			[Scenario]								nvarchar(8)		not null,
			[Version]								nvarchar(3)		null,
			[ObjectNumber]							nvarchar(22)	null,
			[DocumentNumber]						nvarchar(10)	null,
			[DocumentDate]							datetime		null,
			[FunctionalArea]						nvarchar(16)	null,
			[Segment]								nvarchar(10)	null,
			[Fund]									nvarchar(10)	null,
			[Grant]									nvarchar(20)	null,
			[BudgetPeriod]							nvarchar(10)	null,
			[CalculatedCompanyCode]					nvarchar(4)		not null,
			[ValueTypeReporting]					nvarchar(3)		null,
			[MeasureTypeReporting]					nvarchar(6)		null,
			[ValueTypeDetailReporting]				nvarchar(2)		null,
			[StatisticsID]							nvarchar(1)		null,
			[ValuationView]							nvarchar(1)		null,
			[BusinessTransaction]					nvarchar(4)		null,
			[DebitCredit]							nvarchar(1)		null,
			[Currency]								nvarchar(5)		null,
			[PeriodBlock]							int				null,
			[UnitOfMeasure]							nvarchar(3)		null,
			[CostCenterActivity]					nvarchar(22)	null,
			[Account]								nvarchar(10)	null,
			[Amount]								decimal(28, 2)	null,
			[Narration]								nvarchar(50)	null
) on [PRIMARY]
go

create unique index idx_actbudcoststg_unique_actbudcoststgid
on [staging].[ActBudCostStg] ([ActBudCostStgID])

create index idx_actbudcoststg_ledger
on [staging].[ActBudCostStg] ([Ledger])

create index idx_actbudcoststg_controllingarea
on [staging].[ActBudCostStg] ([ControllingArea])

create index idx_actbudcoststg_company_code
on [staging].[ActBudCostStg] ([CompanyCode])

create index idx_actbudcoststg_companycodefromsource
on [staging].[ActBudCostStg] ([CompanyCodeFromSource])

create index idx_actbudcoststg_cost_center
on [staging].[ActBudCostStg] ([CostCenter])

create index idx_actbudcoststg_cost_center_description
on [staging].[ActBudCostStg] ([CostCenterDescription])

create index idx_actbudcoststg_transactionType
on [staging].[ActBudCostStg] ([TransactionType])

create index idx_actbudcoststg_controllingarea_from_objectnumber
on [staging].[ActBudCostStg] ([ControllingArea_From_ObjectNumber])

create index idx_actbudcoststg_companyfromobjectnumber
on [staging].[ActBudCostStg] ([CompanyFromObjectNumber])

create index idx_actbudcoststg_costelement
on [staging].[ActBudCostStg] ([CostElement])

create index idx_actbudcoststg_costelementdescription
on [staging].[ActBudCostStg] ([CostElementDescription])

create index idx_actbudcoststg_finyear
on [staging].[ActBudCostStg] ([FinYear])

create index idx_actbudcoststg_valuetype
on [staging].[ActBudCostStg] ([ValueType])

create index idx_actbudcoststg_scenario
on [staging].[ActBudCostStg] ([Scenario])

create index idx_actbudcoststg_version
on [staging].[ActBudCostStg] ([Version])

create index idx_actbudcoststg_objectnumber
on [staging].[ActBudCostStg] ([ObjectNumber])

create index idx_actbudcoststg_documentnumber
on [staging].[ActBudCostStg] ([DocumentNumber])

create index idx_actbudcoststg_functionalarea
on [staging].[ActBudCostStg] ([FunctionalArea])
