set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Consumables_CE](
			[ConsumablesCEID]			bigint identity(1,1) primary key,
			[ConsumablesShort]			nvarchar(3)		null,
			[Consumables]				nvarchar(50)	null,
			[CostElementInt]			int				null,
			[CostElement]				nvarchar(50)	null,
			[LoadDate]					datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_consumables_ce_unique_consumablesceid
on [dim].[Consumables_CE] ([ConsumablesCEID])

