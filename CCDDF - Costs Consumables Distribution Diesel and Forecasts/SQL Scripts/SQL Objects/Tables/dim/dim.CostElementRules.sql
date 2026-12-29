set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [dim].[CostElementRules]
create table [dim].[CostElementRules](
	[CostRuleID]				bigint identity(1,1) primary key,
	[CompanyID]					bigint			not null,
	[BusinessUnitID]			bigint			not null,
	[CostElementID]			bigint			not null,
	[CostAllocation]			nvarchar(20)	not null,		-- Fixed or Variable or Both
	[Amount]						decimal(28,2)	default 0,		-- Required for Fixed Cost
	[Percentage]				decimal(5,2)	default 0,		-- Required for Variable
	[EffectiveDate]			datetime			null,				-- Date from which the Fixed or Variable  is applied
	[TerminateDate]			datetime			null,				-- Date when this Amount/Percent is no longer active.
	[LoadDateTime]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_costelementrules_unique_costruleid
on [dim].[CostElementRules] ([CostRuleID])

create nonclustered index ncidx_costelementrules_companyid
on [dim].[CostElementRules] ([CompanyID])

create unique index ncidx_costelementrules_businessunitid
on [dim].[CostElementRules] ([BusinessUnitID])
