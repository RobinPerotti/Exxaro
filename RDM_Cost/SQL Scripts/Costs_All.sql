/****** Object:  Table [staging].[Costs_All]    Script Date: 2026/06/22 14:45:46 ******/
set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[Costs_All]
create table [staging].[Costs_All](
	[CostsAllID]					bigint identity(1,1) not null,
	[Ledger]						nvarchar(2)			null,
	[ControllingArea]				nvarchar(4)			null,
	[CompanyCode]					nvarchar(4)			null,
	[CostCenter]					nvarchar(10)		null,
	[CostCenterDescription]			nvarchar(40)		null,
	[Level1]						nvarchar(256)		null,
	[Level1_Description]			nvarchar(40)		null,
	[Level2]						nvarchar(256)		null,
	[Level2_Description]			nvarchar(40)		null,
	[Level3]						nvarchar(256)		null,
	[Level3_Description]			nvarchar(40)		null,
	[Level4]						nvarchar(256)		null,
	[Level4_Description]			nvarchar(40)		null,
	[Level5]						nvarchar(256)		null,
	[Level5_Description]			nvarchar(40)		null,
	[Level6]						nvarchar(256)		null,
	[Level6_Description]			nvarchar(40)		null,
	[Level7]						nvarchar(256)		null,
	[Level7_Description]			nvarchar(40)		null,
	[Level8]						nvarchar(256)		null,
	[Level8_Description]			nvarchar(40)		null,
	[Level9]						nvarchar(256)		null,
	[Level9_Description]			nvarchar(40)		null,
	[Level10]						nvarchar(256)		null,
	[Level10_Description]			nvarchar(40)		null,
	[Level11]						nvarchar(256)		null,
	[Level11_Description]			nvarchar(40)		null,
	[CostElement]					nvarchar(10)		null,
	[CostElementDescription]		nvarchar(20)		null,
	[CE_Level1]						nvarchar(30)		null,
	[CE_Level1_Description]			nvarchar(40)		null,
	[CE_Level2]						nvarchar(30)		null,
	[CE_Level2_Description]			nvarchar(40)		null,
	[CE_Level3]						nvarchar(30)		null,
	[CE_Level3_Description]			nvarchar(40)		null,
	[CE_Level4]						nvarchar(30)		null,
	[CE_Level4_Description]			nvarchar(40)		null,
	[CE_Level5]						nvarchar(30)		null,
	[CE_Level5_Description]			nvarchar(40)		null,
	[CE_Level6]						nvarchar(30)		null,
	[CE_Level6_Description]			nvarchar(40)		null,
	[CE_Level7]						nvarchar(30)		null,
	[CE_Level7_Description]			nvarchar(40)		null,
	[CE_Level8]						nvarchar(30)		null,
	[CE_Level8_Description]			nvarchar(40)		null,
	[CE_Level9]						nvarchar(30)		null,
	[CE_Level9_Description]			nvarchar(40)		null,
	[CE_Level10]					nvarchar(30)		null,
	[CE_Level10_Description]		nvarchar(40)		null,
	[CE_Level11]					nvarchar(30)		null,
	[CE_Level11_Description]		nvarchar(40)		null,
	[Year]							nvarchar(4)			null,
	[ValueType]						nvarchar(2)			null,
	[Scenario]						nvarchar(8)			null,
	[Version]						nvarchar(3)			null,
	[ObjectNumber]					nvarchar(25)		null,
	[FunctionalArea]				nvarchar(16)		null,
	[Segment]						nvarchar(10)		null,
	[Fund]							nvarchar(10)		null,
	[Grant]							nvarchar(20)		null,
	[BudgetPeriod]					nvarchar(10)		null,
	[BusTran]						nvarchar(4)			null,
	[ValueTypeReporting]			nvarchar(3)			null,
	[MeasureTypeReporting]			nvarchar(6)			null,
	[ValueTypeDetailReporting]		nvarchar(2)			null,
	[StatisticsID]					nvarchar(1)			null,
	[ValuationView]					nvarchar(1)			null,
	[DebitCredit]					nvarchar(1)			null,
	[DebitType]						nvarchar(1)			null,
	[Currency]						nvarchar(5)			null,
	[PeriodBlock]					nvarchar(3)			null,
	[UnitOfMeasure]					nvarchar(3)			null,
	[MonthShort]					nvarchar(3)			null,
	[Month]							nvarchar(2)			null,
	[Value]							numeric(28, 2)		default 0,
	[TimeStamp]						numeric(28, 0)		null,
	[LoadDate]						datetime			default getdate(),
primary key clustered 
(
	[costsallid] asc
)with (statistics_norecompute = off, ignore_dup_key = off, optimize_for_sequential_key = off) on [primary]
) on [primary]
go






