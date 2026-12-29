set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[KPI_Tree_Selector](
	[TreeSelectorID]		bigint identity(1,1) primary key,
	[KPI_L1_Code]			nvarchar(10)		null,
	[KPI_L1]				nvarchar(120)		null,
	[KPI_L2_Code]			nvarchar(10)		null,
	[KPI_L2]				nvarchar(120)		null,
	[KPI_L3_Code]			nvarchar(10)		null,
	[KPI_L3]				nvarchar(120)		null,
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_kpi_tree_selector_unique_treeselectorid 
on [dim].[KPI_Tree_Selector] ([TreeSelectorID])




