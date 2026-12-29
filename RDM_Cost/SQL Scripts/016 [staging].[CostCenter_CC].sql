set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostCenter_CC](
	[Mandt]				[varchar](256) null,
	[Company_Code]		[varchar](100) null,
	[Parent]			[varchar](256) null,
	[Group_Node]		[varchar](256) null,
	[Cost_Center]		[varchar](256) null,
	[Level]				[varchar](256) null,
	[Controlling_Area]	[varchar](256) null
) on [PRIMARY]
go


