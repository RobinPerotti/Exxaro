set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [dim].[CostElement]
create table [dim].[CostElement](
	[CostElementID]		bigint identity(1,1) primary key,
	[CostElementCode]		nvarchar(20)	not null,
	[CostElementName]		nvarchar(255)	not null,
	[CE_Node]				nvarchar(20)	null,
	[CE_Level1]				nvarchar(20)	null,
	[CE_Level1_Name]		nvarchar(255)	null,
	[CE_Level2]				nvarchar(20)	null,
	[CE_Level2_Name]		nvarchar(255)	null,
	[CE_Level3]				nvarchar(20)	null,
	[CE_Level3_Name]		nvarchar(255)	null,
	[CE_Level4]				nvarchar(20)	null,
	[CE_Level4_Name]		nvarchar(255)	null,
	[CE_Level5]				nvarchar(20)	null,
	[CE_Level5_Name]		nvarchar(255)	null,
	[CE_Level6]				nvarchar(20)	null,
	[CE_Level6_Name]		nvarchar(255)	null,
	[CE_Level7]				nvarchar(20)	null,
	[CE_Level7_Name]		nvarchar(255)	null,
	[CE_Level8]				nvarchar(20)	null,
	[CE_Level8_Name]		nvarchar(255)	null,
	[CE_Level9]				nvarchar(20)	null,
	[CE_Level9_Name]		nvarchar(255)	null,
	[CE_Level10]			nvarchar(20)	null,
	[CE_Level10_Name]		nvarchar(255)	null,
	[CE_Level11]			nvarchar(20)	null,
	[CE_Level11_Name]		nvarchar(255)	null,
	[LoadDateTime]			datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_costelement_unique_costelementid 
on [dim].[CostElement] ([CostElementID])

create unique index idx_costelement_unique_costelementcode
on [dim].[CostElement] ([CostElementCode])

create nonclustered index ncix_costelement_costelementname
on [dim].[CostElement] ([CostElementName])

create nonclustered index ncix_costelement_cenode
on [dim].[CostElement] ([CE_Node])

create nonclustered index ncix_costelement_ce_level1
on [dim].[CostElement] ([CE_Level1])

create nonclustered index ncix_costelement_ce_level1_name
on [dim].[CostElement] ([CE_Level1_Name])

create nonclustered index ncix_costelement_ce_level2
on [dim].[CostElement] ([CE_Level2])

create nonclustered index ncix_costelement_ce_level2_name
on [dim].[CostElement] ([CE_Level2_Name])

select	CostElementID, CostElementCode, CostElementName, CE_Node, 
			CE_Level1, CE_Level1_Name, CE_Level2, CE_Level2_Name, CE_Level3, CE_Level3_Name, CE_Level4, CE_Level4_Name, CE_Level5, CE_Level5_Name, CE_Level6, CE_Level6_Name,  
         CE_Level7, CE_Level7_Name, CE_Level8, CE_Level8_Name, CE_Level9, CE_Level9_Name, CE_Level10, CE_Level10_Name, CE_Level11, CE_Level11_Name, getdate() LoadDateTime
into		#CC
from     dim.CostElement (nolock)


		set identity_insert [dim].[CostElement] on

			insert into		[dim].[CostElement]
								(CostElementID, CostElementCode, CostElementName, CE_Node, 
								 CE_Level1, CE_Level1_Name, CE_Level2, CE_Level2_Name, CE_Level3, CE_Level3_Name, CE_Level4, CE_Level4_Name, CE_Level5, CE_Level5_Name, CE_Level6, CE_Level6_Name,
								 CE_Level7, CE_Level7_Name, CE_Level8, CE_Level8_Name, CE_Level9, CE_Level9_Name, CE_Level10, CE_Level10_Name, CE_Level11, CE_Level11_Name, LoadDateTime)
			select			CostElementID, CostElementCode, CostElementName, CE_Node, 
								CE_Level1, CE_Level1_Name, CE_Level2, CE_Level2_Name, CE_Level3, CE_Level3_Name, CE_Level4, CE_Level4_Name, CE_Level5, CE_Level5_Name, CE_Level6, CE_Level6_Name,  
								CE_Level7, CE_Level7_Name, CE_Level8, CE_Level8_Name, CE_Level9, CE_Level9_Name, CE_Level10, CE_Level10_Name, CE_Level11, CE_Level11_Name, getdate() LoadDateTime
			from				#CC

		set identity_insert [dim].[CostElement] off


