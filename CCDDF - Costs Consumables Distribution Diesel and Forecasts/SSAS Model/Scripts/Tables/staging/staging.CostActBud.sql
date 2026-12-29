--drop table  [staging].[CostActBud]

create table [staging].[CostActBud] (
[CostActBudID]					bigint identity(1,1) primary key,
[Ledger]                   nvarchar(2)		null,
[ObjectNumber]             nvarchar(30)	null,
[Year]							int				null,
[ValueType]						nvarchar(2)		null,
[Version]						nvarchar(3)		null,
[CostCentre]					nvarchar(20)	null,
[CostElement]					nvarchar(20)	null,
[BusTran]						nvarchar(10)	null,
[ValueTypeReporting]			nvarchar(10)	null,
[MeasureTypeReporting]		nvarchar(10)	null,
[ValueTypeDetailReporting]	nvarchar(10)	null,
[StatistisID]					nvarchar(2)		null,
[ValuatioNView]            nvarchar(2)		null,
[DebitCredit]              nvarchar(2)		null,
[Currency]                 nvarchar(3)		null,
[PeriodBlock]              int				null,
[UnitOfMeasure]            nvarchar(20)	null,
[ActualTC]                 nvarchar(19)	null,
[Month]                    nvarchar(2)		null,
[Value]                    decimal(28,2)	default 0,
[Type]							nvarchar(20)	null,
[DebitType]                nvarchar(1)		null,
[TIMESTMP]                 numeric(28,0)	null,
[CompanyCode]              nvarchar(10)	null,
[FunctionalArea]           nvarchar(20)	null,
[Segment]                  nvarchar(20)	null,
[Fund]							nvarchar(20)	null,
[Grant]                    nvarchar(20)	null,
[BudgetPeriod]             int				null,
[SourceTable]					nvarchar(50)	null,
[LoadDate]                 datetime       default getdate(),
) on [primary]
go

create unique index idx_costactbud_unique_costactbudid
on [staging].[CostActBud] ([CostActBudID])

create nonclustered index ncidx_costactbud_objectnumber
on [staging].[CostActBud] ([ObjectNumber])

create nonclustered index ncidx_costactbud_year
on [staging].[CostActBud] ([Year])

create nonclustered index ncidx_costactbud_costcentre
on [staging].[CostActBud] ([CostCentre])

create nonclustered index ncidx_costactbud_costelement
on [staging].[CostActBud] ([CostElement])

create nonclustered index ncidx_costactbud_curr
on [staging].[CostActBud] ([Currency])

create nonclustered index ncidx_costactbud_unit
on [staging].[CostActBud] ([UnitOfMeasure])

create nonclustered index ncidx_costactbud_type
on [staging].[CostActBud] ([Type])