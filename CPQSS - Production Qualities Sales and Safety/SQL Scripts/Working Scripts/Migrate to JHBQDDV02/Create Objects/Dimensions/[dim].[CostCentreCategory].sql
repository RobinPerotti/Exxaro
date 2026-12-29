set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[CostCentreCategory](
	[CategoryID]			bigint identity(1,1) primary key,
	[CategoryCode]			nvarchar(50)		null,
	[Category]				nvarchar(120)		null,
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_costcentrecategory_unique_categoryid
on [dim].[CostCentreCategory] ([CategoryID])



