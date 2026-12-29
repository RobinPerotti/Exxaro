set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[CostCentre]
create table [dim].[CostCentre](
	[CostCentreID]				bigint identity(1,1) primary key,
	[CostCentre]				nvarchar(50)		not null,
	[CostCentreName]			nvarchar(255)		null,
	[CC_Node]					nvarchar(50)		null,
	[CC_Level1]					nvarchar(50)		null,
	[CC_Level1_Name]			nvarchar(255)		null,
	[CC_Level2]					nvarchar(50)		null,
	[CC_Level2_Name]			nvarchar(255)		null,
	[CC_Level3]					nvarchar(50)		null,
	[CC_Level3_Name]			nvarchar(255)		null,
	[CC_Level4]					nvarchar(50)		null,
	[CC_Level4_Name]			nvarchar(255)		null,
	[CC_Level5]					nvarchar(50)		null,
	[CC_Level5_Name]			nvarchar(255)		null,
	[CC_Level6]					nvarchar(50)		null,
	[CC_Level6_Name]			nvarchar(255)		null,
	[CC_Level7]					nvarchar(50)		null,
	[CC_Level7_Name]			nvarchar(255)		null,
	[CC_Level8]					nvarchar(50)		null,
	[CC_Level8_Name]			nvarchar(255)		null,
	[CC_Level9]					nvarchar(50)		null,
	[CC_Level9_Name]			nvarchar(255)		null,
	[CC_Level10]				nvarchar(50)		null,
	[CC_Level10_Description]	nvarchar(255)		null,
	[CC_Level11]				nvarchar(50)		null,
	[CC_Level11_Description]	nvarchar(255)		null,
	[LoadDate]					datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_costcentre_unique_costcentreid 
on [dim].[CostCentre] ([CostCentreID])

create nonclustered index incx_costcentre_costcentre
on [dim].[CostCentre] ([CostCentre])

create nonclustered index incx_costcentre_costcentrename
on [dim].[CostCentre] ([CostCentreName])
