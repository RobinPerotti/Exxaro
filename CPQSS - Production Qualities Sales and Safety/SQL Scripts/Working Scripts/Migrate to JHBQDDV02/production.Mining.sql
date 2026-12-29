/****** Object:  Table [production].[Mining]    Script Date: 2026/08/25 17:33:53 ******/
set ansi_nulls on
go

set quoted_identifier on
go

create table [production].[Mining](
	[MiningID]			bigint identity(1,1) primary key,
	[BusinessUnit]		nvarchar(100)		not null,
	[Scenario]			nvarchar(100)		not null,
	[Amount]			decimal(18, 2)		default 0,
	[Unit]				nvarchar(50)		not null,
	[KPI]				nvarchar(50)		not null,
	[LoadDateTime]		datetime			default getdate(),
	[Date]				datetime			not null,
	[BusinessKey]		nvarchar(100)		not null
) on [PRIMARY]
go

create unique index idx_mining_unique_miningid
on [production].[Mining] ([MiningID])

create nonclustered index ncidx_mining_business_unit
on [production].[Mining] ([BusinessUnit])

create nonclustered index ncidx_mining_scenario
on [production].[Mining] ([Scenario])

create nonclustered index ncidx_mining_unit
on [production].[Mining] ([Unit])

create nonclustered index ncidx_mining_kpi
on [production].[Mining] ([KPI])

create nonclustered index ncidx_mining_date
on [production].[Mining] ([Date])

create nonclustered index ncidx_mining_business_key
on [production].[Mining] ([BusinessKey])
