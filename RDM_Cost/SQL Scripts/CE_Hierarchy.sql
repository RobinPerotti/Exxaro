set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[CE_Hierarchy](
			[CE_Hierarchy_ID]		int identity(1,1) primary key,
			[MANDT]					nvarchar(3)			null,
			[Parent]				varchar(30)			null,
			[GROUP_NODE]			varchar(30)			null,
			[COST_ELEMENT]			varchar(30)			null,
			[LEVEL]					int					null,
			[CONTROLLING_AREA]		varchar(256)		null
) on [PRIMARY]
go

create unique index idx_ce_hierarchy_unique_ce_hierarchy_id 
on [raw].[CE_Hierarchy] (CE_Hierarchy_ID)

create index idx_ce_hierarchy_cost_element
on [raw].[CE_Hierarchy] ([COST_ELEMENT])

create index idx_ce_hierarchy_group_node
on [raw].[CE_Hierarchy] ([GROUP_NODE])