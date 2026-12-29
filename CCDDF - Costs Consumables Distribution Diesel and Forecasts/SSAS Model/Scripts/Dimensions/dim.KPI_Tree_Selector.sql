set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[KPI_Tree_Selector]
create table [dim].[KPI_Tree_Selector](
	[KPI_Tree_SelectorID]  bigint identity(1,1) primary key,
	[KPI_Level1]		   nvarchar(50)	  not null,
	[KPI_Level1_Name]	   nvarchar(255)  null,
	[KPI_Level2]		   nvarchar(50)	  null,
	[KPI_Level2_Name]	   nvarchar(255)  null,
	[KPI_Level3]		   nvarchar(50)	  null,
	[KPI_Level3_Name]	   nvarchar(255)  null,
	[LoadDate]			   datetime		  default getdate(),
) on [PRIMARY]
go

create unique index idx_kpi_tree_selector_unique_kpi_tree_selectorid
on [dim].[KPI_Tree_Selector] ([KPI_Tree_SelectorID])

create nonclustered index incx_kpi_tree_selector_kpi_level1
on[dim].[KPI_Tree_Selector] ([KPI_Level1])