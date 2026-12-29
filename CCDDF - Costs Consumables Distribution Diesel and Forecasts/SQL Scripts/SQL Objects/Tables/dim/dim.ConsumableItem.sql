
set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[ConsumableItem]
create table [dim].[ConsumableItem](
	[ConsumableItemID]	bigint identity(1,1) primary key,
	[ConsumableCode]		nvarchar(50)	not null,
	[ConsumableName]		nvarchar(255)	not null,
	[LoadDateTime]			datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_consumableitem_unique_consumableid 
on [dim].[ConsumableItem] ([ConsumableCode])

create unique index idx_consumableitem_unique_consumablecode
on [dim].[ConsumableItem] ([ConsumableCode])




		set identity_insert  [dim].[ConsumableItem] on

					insert into [dim].[ConsumableItem]
									([ConsumableItemID], [ConsumableCode],	[ConsumableName], [LoadDateTime])
					select		[ID], [Code],	[Name], [LoadDateTime]
					from		  (select 1	[ID], 'BLA' [Code],	'Blasting'		[Name], getdate() [LoadDateTime]
									union all select 2	[ID], 'DIE' [Code],	'Diesel'			[Name], getdate() [LoadDateTime]
									union all select 3	[ID], 'DRI' [Code],	'Drilling'		[Name], getdate() [LoadDateTime]
									union all select 4	[ID], 'ENE' [Code],	'Energy'			[Name], getdate() [LoadDateTime]
									union all select 5	[ID], 'FLO' [Code],	'Flocculant'	[Name], getdate() [LoadDateTime]
									union all select 6	[ID], 'MAG' [Code],	'Magnetite'		[Name], getdate() [LoadDateTime]
									union all select 7	[ID], 'UNA' [Code],	'Unassigned	'	[Name], getdate() [LoadDateTime]
									union all select 8	[ID], 'ELE' [Code],	'Electricity'	[Name], getdate() [LoadDateTime]) [C]

		set identity_insert  [dim].[ConsumableItem] off