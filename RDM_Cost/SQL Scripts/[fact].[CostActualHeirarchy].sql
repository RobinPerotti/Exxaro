set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[CostActualHeirarchy](
			[CostActualHeirarchyID]		bigint identity(1,1) primary key,
			[CostActualID]				bigint				not null,		--		Table Row ID from CostActual Table
			[ExxaroCode]				nvarchar(3)			not null,		--	*	[MANDT]	}			
			[ControllingArea]			nvarchar(4)			not null,		--	*	[KOKRS]	}	These three fields are the Primary Key
			[DocumentNumber]			nvarchar(10)		not null,		--	*	[BELNR]	}
			[CostCenter]				nvarchar(10)		null,			--		[KOSTL]	 
			[CostCenterDescription]		nvarchar(40)		null,			--		[CSKT] - [KTEXT]
			[CC_Level1]					nvarchar(10)		null,			 
			[CC_Level1_Description]		nvarchar(40)		null,			 
			[CC_Level2]                 nvarchar(10)		null,			 
			[CC_Level2_Description]     nvarchar(40)		null,			 
			[CC_Level3]                 nvarchar(10)		null,			 
			[CC_Level3_Description]     nvarchar(40)		null,			 
			[CC_Level4]                 nvarchar(10)		null,			 
			[CC_Level4_Description]     nvarchar(40)		null,			 
			[CC_Level5]                 nvarchar(10)		null,			 
			[CC_Level5_Description]     nvarchar(40)		null,			 
			[CC_Level6]                 nvarchar(10)		null,			 
			[CC_Level6_Description]     nvarchar(40)		null,			 
			[CC_Level7]                 nvarchar(10)		null,			 
			[CC_Level7_Description]     nvarchar(40)		null,			 
			[CC_Level8]                 nvarchar(10)		null,			 
			[CC_Level8_Description]     nvarchar(40)		null,			 
			[CC_Level9]                 nvarchar(10)		null,			 
			[CC_Level9_Description]     nvarchar(40)		null,			 
			[CC_Level10]                nvarchar(10)		null,			 
			[CC_Level10_Description]    nvarchar(40)		null,			 
			[CC_Level11]                nvarchar(10)		null,			 
			[CC_Level11_Description]    nvarchar(40)		null,			 
			[CostElement]               nvarchar(10)		null,		--		[KSTAR]	 
			[CostElementDesciption]     nvarchar(20)		null,		--		[CSKU] - [KTEXT]
			[CE_Level1]                 nvarchar(10)		null,      		 
			[CE_Level1_Description]     nvarchar(40)		null,      		 
			[CE_Level2]                 nvarchar(10)		null,      		 
			[CE_Level2_Description]     nvarchar(40)		null,      		 
			[CE_Level3]                 nvarchar(10)		null,      		 
			[CE_Level3_Description]     nvarchar(40)		null,      		 
			[CE_Level4]                 nvarchar(10)		null,      		 
			[CE_Level4_Description]     nvarchar(40)		null,      		 
			[CE_Level5]                 nvarchar(10)		null,      		 
			[CE_Level5_Description]     nvarchar(40)		null,      		 
			[CE_Level6]                 nvarchar(10)		null,      		 
			[CE_Level6_Description]     nvarchar(40)		null,      		 
			[CE_Level7]                 nvarchar(10)		null,      		 
			[CE_Level7_Description]     nvarchar(40)		null,      		 
			[CE_Level8]                 nvarchar(10)		null,      		 
			[CE_Level8_Description]     nvarchar(40)		null,      		 
			[CE_Level9]                 nvarchar(10)		null,      		 
			[CE_Level9_Description]     nvarchar(40)		null,      		 
			[CE_Level10]                nvarchar(10)		null,      		 
			[CE_Level10_Description]    nvarchar(40)		null,      		 
			[CE_Level11]                nvarchar(10)		null,      		 
			[CE_Level11_Description]    nvarchar(40)		null,      		 
			[LoadDate]					datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_costactualheirarchy_unique_costactualheirarchyid 
on [fact].[CostActualHeirarchy] ([CostActualHeirarchyID])

create unique index idx_costactualheirarchy_costactualid 
on [fact].[CostActualHeirarchy] ([CostActualID])	

create unique index idx_costactualheirarchy_exxarocode
on [fact].[CostActualHeirarchy] ([ExxaroCode])	

create unique index idx_costactualheirarchy_controllingarea
on [fact].[CostActualHeirarchy] ([ControllingArea])	

create unique index idx_costactualheirarchy_documentnumber
on [fact].[CostActualHeirarchy] ([DocumentNumber])		

create unique index idx_costactualheirarchy_costcenter
on [fact].[CostActualHeirarchy] ([CostCenter])	

create unique index idx_costactualheirarchy_costelement
on [fact].[CostActualHeirarchy] ([CostElement])				

create unique index idx_costactualheirarchy_cc_level1
on [fact].[CostActualHeirarchy] ([CC_Level1])

create unique index idx_costactualheirarchy_cc_level2
on [fact].[CostActualHeirarchy] ([CC_Level2])

create unique index idx_costactualheirarchy_cc_level3
on [fact].[CostActualHeirarchy] ([CC_Level3])

create unique index idx_costactualheirarchy_cc_level4
on [fact].[CostActualHeirarchy] ([CC_Level4])

create unique index idx_costactualheirarchy_cc_level5
on [fact].[CostActualHeirarchy] ([CC_Level5])

create unique index idx_costactualheirarchy_ce_level1
on [fact].[CostActualHeirarchy] ([CE_Level1])

create unique index idx_costactualheirarchy_ce_level2
on [fact].[CostActualHeirarchy] ([CE_Level2])

create unique index idx_costactualheirarchy_ce_level3
on [fact].[CostActualHeirarchy] ([CE_Level3])

create unique index idx_costactualheirarchy_ce_level4
on [fact].[CostActualHeirarchy] ([CE_Level4])

create unique index idx_costactualheirarchy_ce_level5
on [fact].[CostActualHeirarchy] ([CE_Level5])