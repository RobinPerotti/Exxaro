set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Consumables](
			[ConsumablesID]		bigint identity(1,1) primary key,
			[Consumables]		nvarchar(50) null,
			[ConsumablesShort]	nvarchar(10) null,
			[LoadDate]			datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_consumables_unique_consumablesid 
on [dim].[Consumables] ([consumablesID])

create index idx_consumables_consumable
on [dim].[Consumables] ([consumables])

