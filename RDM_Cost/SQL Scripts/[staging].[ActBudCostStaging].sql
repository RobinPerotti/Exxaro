create table [staging].[ActBudCostStaging](
			[ActBudCostStagingID]				bigint identity(1,1) primary key,
			[Ledger]							nvarchar(2)		null,
			[ObjectNumber]						nvarchar(25)	null,
			[DocumentNumber]					nvarchar(20)	null,
			[DocumentDate]						datetime		null,
			[Year]								nvarchar(4)		null,
			[ValueType]							nvarchar(2)		null,
			[Version]							nvarchar(3)		null,
			[CostElement]						nvarchar(10)	null,
			[BusTran]							nvarchar(4)		null,
			[ValueTypeReporting]				nvarchar(3)		null,
			[MeasureTypeReporting]				nvarchar(6)		null,
			[ValueTypeDetailReporting]			nvarchar(2)		null,
			[StatisticsID]						nvarchar(1)		null,
			[ValuationView] 					nvarchar(1)		null,
			[DebitCredit]						nvarchar(1)		null,
			[Currency]							nvarchar(5)		null,
			[PeriodBlock]						nvarchar(20)	null,
			[UnitOfMeasure]						nvarchar(3)		null,
			[MonthShort]						nvarchar(3)		null,
			[Month]								int				null,
			[Value]								decimal(28,1)	null,
			[Type]								nvarchar(10)	null,
			[DebitType]							nvarchar(20)	null,
			[TimeStamp]							nvarchar(20)	null,
			[CompanyCode]						nvarchar(4)		null,
			[FunctionalArea]					nvarchar(16)	null,
			[Segment]							nvarchar(10)	null,
			[Fund]								nvarchar(10)	null,
			[Grant]								nvarchar(20)	null,
			[BudgetPeriod]						nvarchar(10)	null,
			[LoadDate]							datetime		default getdate(),
			[Account]							nvarchar(10)	null,
			[Narration]							nvarchar(255)	null
			) on [PRIMARY]
go

create unique index idx_actbudcoststaging_unique_actbudcoststagingid
on [staging].[ActBudCostStaging] ([ActBudCostStagingID])

create index idx_actbudcoststaging_ledger
on [staging].[ActBudCostStaging] ([Ledger])

create index idx_actbudcoststaging_object_number
on [staging].[ActBudCostStaging] ([ObjectNumber])

create index idx_actbudcoststaging_document_number
on [staging].[ActBudCostStaging] ([DocumentNumber])

create index idx_actbudcoststaging_document_date
on [staging].[ActBudCostStaging] ([DocumentDate])

create index idx_actbudcoststaging_year
on [staging].[ActBudCostStaging] ([Year])

create index idx_actbudcoststaging_value_type
on [staging].[ActBudCostStaging] ([ValueType])

create index idx_actbudcoststaging_version
on [staging].[ActBudCostStaging] ([Version])

create index idx_actbudcoststaging_cost_element
on [staging].[ActBudCostStaging] ([CostElement])

create index idx_actbudcoststaging_business_transaction
on [staging].[ActBudCostStaging] ([BusTran])

create index idx_actbudcoststaging_currency
on [staging].[ActBudCostStaging] ([Currency])

create index idx_actbudcoststaging_month_short
on [staging].[ActBudCostStaging] ([MonthShort])

create index idx_actbudcoststaging_month
on [staging].[ActBudCostStaging] ([Month])

create index idx_actbudcoststaging_value
on [staging].[ActBudCostStaging] ([Value])

create index idx_actbudcoststaging_company_code
on [staging].[ActBudCostStaging] ([CompanyCode])

create index idx_actbudcoststaging_account
on [staging].[ActBudCostStaging] ([Account])
