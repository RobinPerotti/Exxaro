set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[Mining]
create table [staging].[Mining](
	[MiningID]		bigint identity(1,1) primary key,
	[MiningDate]	datetime				not null,
	[BusinessUnit]	nvarchar(100)		not null,
	[Scenario]		nvarchar(100)		not null,
	[Unit]			nvarchar(50)		not null,
	[KPI]				nvarchar(50)		not null,
	[BusinessKey]	nvarchar(100)		not null,
	[Amount]			decimal(18, 2)		null,
	[LoadDate]		datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_mining_unique_miningid
on [staging].[Mining] ([MiningID])

create nonclustered index incx_mining_miningdate
on [staging].[Mining] ([MiningDate])

create nonclustered index incx_mining_businessunit
on [staging].[Mining] ([BusinessUnit])

create nonclustered index incx_mining_scenario
on [staging].[Mining] ([Scenario])

create nonclustered index incx_mining_unit
on [staging].[Mining] ([Unit])

create nonclustered index incx_mining_kpi
on [staging].[Mining] ([KPI])

create nonclustered index incx_mining_businesskey
on [staging].[Mining] ([BusinessKey])

