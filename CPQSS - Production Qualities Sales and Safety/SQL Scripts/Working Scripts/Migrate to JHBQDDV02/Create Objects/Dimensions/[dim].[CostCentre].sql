set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[CostCentre](
			[CostCentreID]			bigint identity(1,1) primary key,
			[CostCentre]			nvarchar(20)	not null,
			[CostCentreDescription]	nvarchar(50)	not null,
			[BU]					nvarchar(4)		null,
			[CompanyCode]			nvarchar(4)		null,
			[LoadDate]				datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_costcentre_unique_costcentreid 
on [dim].[CostCentre] ([CostCentreID])

create index idx_allocation_cc_ce_id
on [dim].[CostCentre] ([CostCentre])

