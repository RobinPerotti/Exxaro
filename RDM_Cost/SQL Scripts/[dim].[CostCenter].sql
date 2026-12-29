set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[CostCenter](
			[CostCenterID]				bigint identity(1,1) primary key,		
			[Client]					nvarchar(3)			not null,
			[ObjectNumber]				nvarchar(20)		not null,
			[Controlling_Area]			nvarchar(4)			not null,
			[Cost_Center]				nvarchar(10)		not null,
			[Valid_To_Date]				date				null,
			[Valid_From_Date]			date				null,
			[Company_Code]				nvarchar(4)			null,
			[Cost_Center_Category]		nvarchar(2)			null,
			[Language_Key]				nvarchar(1)			not null,
			[CostCenter_Desc]			nvarchar(20)		null,
			[Long_Description]			nvarchar(40)		null,
			[Search_Term]				nvarchar(20)		null,
			[Load_Date]					date				null,
			[DWH_Load_Date]				datetime			default getdate(),
) on [PRIMARY]
go			

create unique index idx_costcenter_unique_costcenterid
on [dim].[CostCenter] ([CostCenterID])

create index idx_costcenter_client
on [dim].[CostCenter] ([Client])

create index idx_costcenter_objectnumber
on [dim].[CostCenter] ([ObjectNumber])

create index idx_costcenter_controlling_area
on [dim].[CostCenter] ([Controlling_Area])

create index idx_costcenter_cost_center
on [dim].[CostCenter] ([Cost_Center])

create index idx_costcenter_company_code
on [dim].[CostCenter] ([Company_Code])

create index idx_costcenter_cost_center_category
on [dim].[CostCenter] ([Cost_Center_Category])

create index idx_costcenter_costcenter_desc
on [dim].[CostCenter] ([CostCenter_Desc])

