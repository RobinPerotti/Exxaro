set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostCenter](
	[Mandt]				[varchar](256) NULL,
	[Company_Code]		[varchar](100) NULL,
	[Parent]			[varchar](256) NULL,
	[Group_Node]		[varchar](256) NULL,
	[Cost_Center]		[varchar](256) NULL,
	[Level]				[varchar](256) NULL,
	[Controlling_Area]	[varchar](256) NULL
) on [PRIMARY]
go
