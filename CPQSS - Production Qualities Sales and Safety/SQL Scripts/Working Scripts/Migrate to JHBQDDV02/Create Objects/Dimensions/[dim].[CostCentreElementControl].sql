set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[CC_CE_Control](
	[CC_CE_ControlID]		bigint identity(1,1) primary key,
	[BU]					nvarchar(10)		null,
	[BusinessUnit]			nvarchar(50)		null,
	[CompanyCode]			nvarchar(10)		null,
	[CompanyName]			nvarchar(50)		null,
	[CC_CE_ID]				nvarchar(120)		not null,
	[CostCentre]			nvarchar(20)		not null,
	[CostCentreName]		nvarchar(50)		null,
	[CostElement]			nvarchar(20)		not null,
	[CostElementName]		nvarchar(50)		null,
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_cc_ce_control_unique_cc_ce_controlid
on [dim].[CC_CE_Control] ([CC_CE_ControlID])



