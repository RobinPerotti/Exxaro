set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[CostCentreDetail](
			[CostCentreID]			bigint identity(1,1) primary key,
			[BU]					nvarchar(10)	null,
			[CompanyCode]			nvarchar(10)	null,			
			[CategoryCode]			nvarchar(1)		null,
			[CategoryDescription]	nvarchar(120)	null,
			[ObjectNumber]			nvarchar(25)	null,
			[CostCentre]			nvarchar(20)	null,
			[CostCentreDescription]	nvarchar(50)	null,
			[ParentGroup]			nvarchar(20)	null,
			[ParentName]			nvarchar(255)	null,
			[CC_Lvl1]				nvarchar(15)	null,
			[CC_Lvl1_Name]			nvarchar(40)	null,
			[CC_Lvl1_Seq]			int				null,
			[CC_Lvl2]				nvarchar(15)	null,
			[CC_Lvl2_Name]			nvarchar(40)	null,
			[CC_Lvl2_Seq]			int				null,
			[CC_Lvl3]				nvarchar(15)	null,
			[CC_Lvl3_Name]			nvarchar(40)	null,
			[CC_Lvl3_Seq]			int				null,
			[CC_Lvl4]				nvarchar(15)	null,
			[CC_Lvl4_Name]			nvarchar(40)	null,
			[CC_Lvl4_Seq]			int				null,
			[CC_Lvl5]				nvarchar(15)	null,
			[CC_Lvl5_Name]			nvarchar(40)	null,
			[CC_Lvl5_Seq]			int				null,
			[CC_Lvl6]				nvarchar(15)	null,
			[CC_Lvl6_Name]			nvarchar(40)	null,
			[CC_Lvl6_Seq]			int				null,
			[CC_Lvl7]				nvarchar(15)	null,
			[CC_Lvl7_Name]			nvarchar(40)	null,
			[CC_Lvl7_Seq]			int				null,
			[CC_Lvl8]				nvarchar(15)	null,
			[CC_Lvl8_Name]			nvarchar(40)	null,
			[CC_Lvl8_Seq]			int				null,
			[CC_Lvl9]				nvarchar(15)	null,
			[CC_Lvl9_Name]			nvarchar(40)	null,
			[CC_Lvl9_Seq]			int				null,
			[CC_Lvl10]				nvarchar(15)	null,
			[CC_Lvl10_Name]			nvarchar(40)	null,
			[CC_Lvl10_Seq]			int				null,
			[CC_Lvl11]				nvarchar(15)	null,
			[CC_Lvl11_Name]			nvarchar(40)	null,
			[CC_Lvl11_Seq]			int				null,
			[RangeFrom]				nvarchar(20)	null,
			[RangeTo]				nvarchar(20)	null,
			[IsActive]				bit				default 1,
			[LoadDate]				datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_cost_centre_detail_unique_costcentreid
on [dim].[CostCentreDetail] ([CostCentreID])


