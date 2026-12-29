set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[CCategory]
create table [dim].[Category](
	[CategoryID]			bigint identity(1,1) primary key,
	[CategoryCode]			nvarchar(50)		not null,
	[CategoryName]			nvarchar(255)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_category_unique_categoryid 
on [dim].[Category] ([CategoryID])

create nonclustered index ncidx_category_category_code
on [dim].[Category] ([CategoryCode])

create nonclustered index ncidx_category_category_name
on [dim].[Category] ([CategoryName])


--insert into [dim].[Category](
--[CategoryCode], [CategoryName])
--select 'MIN', 'Mining'
--union all select 'PRD', 'Production'


