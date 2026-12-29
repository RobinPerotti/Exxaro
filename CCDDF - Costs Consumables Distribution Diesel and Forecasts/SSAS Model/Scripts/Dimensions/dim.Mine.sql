set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Mine]
create table [dim].[Mine](
	[MineID]				bigint identity(1,1) primary key,
	[Mine]					nvarchar(50)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_mine_unique_mineid 
on [dim].[Mine] ([MineID])

create nonclustered index incx_mine_mine
on [dim].[Mine] ([Mine])
