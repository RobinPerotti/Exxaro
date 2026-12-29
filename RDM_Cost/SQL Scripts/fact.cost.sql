
set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[Cost](
	[CostFactID]				bigint identity(1,1) primary key,
	[Ledger]					nvarchar(2)		null,
	[BU]						nvarchar(4)		not null,
	[CC-CE ID]					nvarchar(21)	not null,
	[ObjectNumber]				nvarchar(22) 	null,
	[ControllingArea]			nvarchar(4) 	null,
	[CostCenter]				nvarchar(10) 	null,
	[CostCentrDescription]		nvarchar(40) 	null,
	[LEVEL1]					nvarchar(256) 	null,
	[LEVEL1_DESCRIPTION]		nvarchar(40) 	null,
	[LEVEL2]					nvarchar(256) 	null,
	[LEVEL2_DESCRIPTION]		nvarchar(40) 	null,
	[LEVEL3]					nvarchar(256) 	null,
	[LEVEL3_DESCRIPTION]		nvarchar(40) 	null,
	[LEVEL4]					nvarchar(256) 	null,
	[LEVEL4_DESCRIPTION]		nvarchar(40) 	null,
	[LEVEL5]					nvarchar(256) 	null,
	[LEVEL5_DESCRIPTION]		nvarchar(40) 	null,
	[LEVEL6]					nvarchar(256) 	null,
	[LEVEL6_DESCRIPTION]		nvarchar(40) 	null,
	[LEVEL7]					nvarchar(256) 	null,
	[LEVEL7_DESCRIPTION]		nvarchar(40) 	null,
	[LEVEL8]					nvarchar(256) 	null,
	[LEVEL8_DESCRIPTION]		nvarchar(40) 	null,
	[LEVEL9]					nvarchar(256) 	null,
	[LEVEL9_DESCRIPTION]		nvarchar(40) 	null,
	[LEVEL10]					nvarchar(256) 	null,
	[LEVEL10_DESCRIPTION]		nvarchar(40) 	null,
	[LEVEL11]					nvarchar(256) 	null,
	[LEVEL11_DESCRIPTION]		nvarchar(40) 	null,
	[CompanyCode]				nvarchar(4) 	null,
	[Year]						nvarchar(4) 	null,
	[ValueType]					nvarchar(2) 	null,
	[Version]					nvarchar(3) 	null,
	[CostElement]				nvarchar(10) 	null,
	[CostElementDesciption]		nvarchar(20) 	null,
	[CE_LEVEL1]					nvarchar(30) 	null,
	[CE_LEVEL1_DESCRIPTION]		nvarchar(40) 	null,
	[CE_LEVEL2]					nvarchar(30) 	null,
	[CE_LEVEL2_DESCRIPTION]		nvarchar(40) 	null,
	[CE_LEVEL3]					nvarchar(30) 	null,
	[CE_LEVEL3_DESCRIPTION]		nvarchar(40) 	null,
	[CE_LEVEL4]					nvarchar(30) 	null,
	[CE_LEVEL4_DESCRIPTION]		nvarchar(40) 	null,
	[CE_LEVEL5]					nvarchar(30) 	null,
	[CE_LEVEL5_DESCRIPTION]		nvarchar(40) 	null,
	[CE_LEVEL6]					nvarchar(30) 	null,
	[CE_LEVEL6_DESCRIPTION]		nvarchar(40) 	null,
	[CE_LEVEL7]					nvarchar(30) 	null,
	[CE_LEVEL7_DESCRIPTION]		nvarchar(40) 	null,
	[CE_LEVEL8]					nvarchar(30) 	null,
	[CE_LEVEL8_DESCRIPTION]		nvarchar(40) 	null,
	[CE_LEVEL9]					nvarchar(30) 	null,
	[CE_LEVEL9_DESCRIPTION]		nvarchar(40) 	null,
	[CE_LEVEL10]				nvarchar(30) 	null,
	[CE_LEVEL10_DESCRIPTION]	nvarchar(40) 	null,
	[CE_LEVEL11]				nvarchar(30) 	null,
	[CE_LEVEL11_DESCRIPTION]	nvarchar(40) 	null,
	[BusTran]					nvarchar(4) 	null,
	[ValueTypeReporting]		nvarchar(3) 	null,
	[MeasureTypeReporting]		nvarchar(6) 	null,
	[ValueTypeDetailReporting]	nvarchar(2) 	null,
	[StatisticsID]				nvarchar(1) 	null,
	[ValuationView]				nvarchar(1) 	null,
	[DebitCredit]				nvarchar(1) 	null,
	[Currency]					nvarchar(5) 	null,
	[PeriodBlock]				nvarchar(3) 	null,
	[UnitOfMeasure]				nvarchar(3) 	null,
	[MonthShort]				nvarchar(3)		null,
	[Month]						nvarchar(2) 	null,
	[Value]						numeric(28, 2)	null,
	[Type]						nvarchar(6)		null,
	[DebitType]					nvarchar(1)		null,
	[TIMESTMP]					numeric(28, 0)	null,
	[FunctionalArea]			nvarchar(16)	null,
	[Segment]					nvarchar(10)	null,
	[Fund]						nvarchar(10)	null,
	[Grant]						nvarchar(20)	null,
	[BudgetPeriod]				nvarchar(10)	null,
	[LoadDate]					datetime		default getdate()
) ON [PRIMARY]
GO

create unique index idx_cost_unique_cc_costfactid 
on [fact].[Cost] (CostFactID)

create index idx_cost_bu
on [fact].[Cost] ([BU])

create index idx_cost_CC_CE_ID
on [fact].[Cost] ([CC-CE ID])

create index idx_cost_objectnumber
on [fact].[Cost] ([ObjectNumber])	

create index idx_cost_controllingarea
on [fact].[Cost] ([ControllingArea])

create index idx_cost_costcenter
on [fact].[Cost] ([CostCenter])		

create index idx_cost_costcentrdescription
on [fact].[Cost] ([CostCentrDescription])

create index idx_cost_level1
on [fact].[Cost] ([LEVEL1])				

create index idx_cost_companycode
on [fact].[Cost] ([CompanyCode])

create index idx_cost_year
on [fact].[Cost] ([Year])	

create index idx_cost_valuetype
on [fact].[Cost] ([ValueType])	

create index idx_cost_version
on [fact].[Cost] ([Version])	

create index idx_cost_costelement
on [fact].[Cost] ([CostElement])	

create index idx_cost_costelementdesciption
on [fact].[Cost] ([CostElementDesciption])