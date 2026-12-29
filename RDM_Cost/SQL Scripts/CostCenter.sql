set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[CostCenter](
			[CostCenter_ID]		int identity(1,1) primary key,
			[Mandt]				varchar(256)	null,
			[Parent]			varchar(256)	null,
			[Group_Node]		varchar(256)	null,
			[Cost_Center]		varchar(256)	null,
			[Level]				varchar(256)	null,
			[Controlling_Area]	varchar(256)	null
) on [PRIMARY]
go

create unique index idx_costcenter_unique_costcenter_id 
on [raw].[CostCenter] (CostCenter_ID)

create index idx_costcenter_cost_center
on [raw].[CostCenter] ([Cost_Center])

create index idx_costcenter_group
on [raw].[CostCenter] ([Group_Node])

create index idx_costcenter_parent
on [raw].[CostCenter] ([Parent])