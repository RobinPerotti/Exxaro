set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Consumables](
			[ConsumablesID]			bigint identity(1,1) primary key,
			[Consumables]			nvarchar(50) null,
			[ConsumablesCode]		nvarchar(50) null
) on [PRIMARY]
go

create unique index idx_consumables_unique_consumablesid
on [dim].[Consumables] ([ConsumablesID])

create index idx_consumables_consumables
on [dim].[Consumables] ([Consumables])

create index idx_consumables_consumables_code
on [dim].[Consumables] ([ConsumablesCode])
