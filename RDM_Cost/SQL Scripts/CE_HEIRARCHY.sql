
set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CE_HIERARCHY](
	[MANDT] [nvarchar](3) NULL,
	[Parent] [varchar](30) NULL,
	[GROUP_NODE] [varchar](30) NULL,
	[COST_ELEMENT] [varchar](30) NULL,
	[LEVEL] [int] NULL,
	[CONTROLLING_AREA] [varchar](256) NULL
) on [PRIMARY]
go


