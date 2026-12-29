set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[CostElement]
create table [dim].[CostElement](
	[CostElementID]				bigint identity(1,1) primary key,
	[CostElement]				nvarchar(50)		not null,
	[CostElementName]			nvarchar(255)		null,
	[CE_Node]					nvarchar(50)		null,
	[CE_Level1]					nvarchar(50)		null,
	[CE_Level1_Name]			nvarchar(255)		null,
	[CE_Level2]					nvarchar(50)		null,
	[CE_Level2_Name]			nvarchar(255)		null,
	[CE_Level3]					nvarchar(50)		null,
	[CE_Level3_Name]			nvarchar(255)		null,
	[CE_Level4]					nvarchar(50)		null,
	[CE_Level4_Name]			nvarchar(255)		null,
	[CE_Level5]					nvarchar(50)		null,
	[CE_Level5_Name]			nvarchar(255)		null,
	[CE_Level6]					nvarchar(50)		null,
	[CE_Level6_Name]			nvarchar(255)		null,
	[CE_Level7]					nvarchar(50)		null,
	[CE_Level7_Name]			nvarchar(255)		null,
	[CE_Level8]					nvarchar(50)		null,
	[CE_Level8_Name]			nvarchar(255)		null,
	[CE_Level9]					nvarchar(50)		null,
	[CE_Level9_Name]			nvarchar(255)		null,
	[CE_Level10]				nvarchar(50)		null,
	[CE_Level10_Description]	nvarchar(255)		null,
	[CE_Level11]				nvarchar(50)		null,
	[CE_Level11_Description]	nvarchar(255)		null,
	[LoadDate]					datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_costelement_unique_costelementid 
on [dim].[CostElement] ([CostElementID])

create nonclustered index incx_costcentre_costelement
on [dim].[CostElement] ([CostElement])

create nonclustered index incx_costcentre_costelementname
on [dim].[CostElement] ([CostElementName])

