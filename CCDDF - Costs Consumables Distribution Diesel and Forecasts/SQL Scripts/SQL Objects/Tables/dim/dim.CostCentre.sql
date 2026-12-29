set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [dim].[CostCentre]
create table [dim].[CostCentre](
	[CostCentreID]		bigint identity(1,1) primary key,
	[CostCentreCode]	nvarchar(20)	not null,
	[CostCentreName]	nvarchar(255)	not null,
	[CompanyID]			bigint			null,
	[CurrencyID]		bigint			null,
	[CC_Node]			nvarchar(20)	null,
	[CC_Level1]			nvarchar(20)	null,
	[CC_Level1_Name]	nvarchar(255)	null,
	[CC_Level2]			nvarchar(20)	null,
	[CC_Level2_Name]	nvarchar(255)	null,
	[CC_Level3]			nvarchar(20)	null,
	[CC_Level3_Name]	nvarchar(255)	null,
	[CC_Level4]			nvarchar(20)	null,
	[CC_Level4_Name]	nvarchar(255)	null,
	[CC_Level5]			nvarchar(20)	null,
	[CC_Level5_Name]	nvarchar(255)	null,
	[CC_Level6]			nvarchar(20)	null,
	[CC_Level6_Name]	nvarchar(255)	null,
	[CC_Level7]			nvarchar(20)	null,
	[CC_Level7_Name]	nvarchar(255)	null,
	[CC_Level8]			nvarchar(20)	null,
	[CC_Level8_Name]	nvarchar(255)	null,
	[CC_Level9]			nvarchar(20)	null,
	[CC_Level9_Name]	nvarchar(255)	null,
	[CC_Level10]		nvarchar(20)	null,
	[CC_Level10_Name] nvarchar(255)	null,
	[CC_Level11]		nvarchar(20)	null,
	[CC_Level11_Name] nvarchar(255)	null,
	[ObjectNumber]		nvarchar(22)	null,
	[ExistInCSKT]		bit				default 0,
	[LoadDateTime]		datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_costcentre_unique_costcentreid 
on [dim].[CostCentre] ([CostCentreID])

create unique index idx_costcentre_unique_costcentrecode
on [dim].[CostCentre] ([CostCentreCode])

create nonclustered index ncix_costcentre_costcentrename
on [dim].[CostCentre] ([CostCentreName])

create nonclustered index ncix_costcentre_ccnode
on [dim].[CostCentre] ([CC_Node])

create nonclustered index ncix_costcentre_cc_level1
on [dim].[CostCentre] ([CC_Level1])

create nonclustered index ncix_costcentre_cc_level1_name
on [dim].[CostCentre] ([CC_Level1_Name])

create nonclustered index ncix_costcentre_companyid
on [dim].[CostCentre] ([CompanyID])

create nonclustered index ncix_costcentre_currencyid
on [dim].[CostCentre] ([CurrencyID])

create nonclustered index ncix_costcentre_objectnumber
on [dim].[CostCentre] ([ObjectNumber])

select distinct left(CostCentreCode,2)
from dim.CostCentre
order by left(CostCentreCode,2)

select *
into [archive].[CostCentre]
from dim.CostCentre (nolock)


BC01
GG01
LP01
EMC1
CM01
CB01
DN01
EC01
HL01
TS01



select	CostCentreID, CostCentreCode, CostCentreName, 
			case when left(CostCentreCode,2) = 'BC'  then 1 when left(CostCentreCode,2) = 'GG'  then 2 when left(CostCentreCode,2) = 'LP'  then 3 else 4 end CompanyID, 2 CurrencyID,
			CC_Node, CC_Level1, CC_Level1_Name, CC_Level2, CC_Level2_Name, CC_Level3, CC_Level3_Name, CC_Level4, CC_Level4_Name, CC_Level5, CC_Level5_Name, CC_Level6, CC_Level6_Name,  
         CC_Level7, CC_Level7_Name, CC_Level8, CC_Level8_Name, CC_Level9, CC_Level9_Name, CC_Level10, CC_Level10_Name, CC_Level11, CC_Level11_Name, 
			concat('KSIM01',CostCentreCode) [ObjectNumber], [ExistInCSKT], getdate() LoadDateTime
into		#CC
from     dim.CostCentre (nolock)


		set identity_insert [dim].[CostCentre] on

			insert into		[dim].[CostCentre]
								(CostCentreID, CostCentreCode, CostCentreName, [CompanyID], [CurrencyID], CC_Node, 
								 CC_Level1, CC_Level1_Name, CC_Level2, CC_Level2_Name, CC_Level3, CC_Level3_Name, CC_Level4, CC_Level4_Name, CC_Level5, CC_Level5_Name, CC_Level6, CC_Level6_Name,
								 CC_Level7, CC_Level7_Name, CC_Level8, CC_Level8_Name, CC_Level9, CC_Level9_Name, CC_Level10, CC_Level10_Name, CC_Level11, CC_Level11_Name, [ObjectNumber], [ExistInCSKT], LoadDateTime)
			select			CostCentreID, CostCentreCode, CostCentreName, [CompanyID], [CurrencyID], CC_Node, CC_Level1, CC_Level1_Name, CC_Level2, CC_Level2_Name, CC_Level3, CC_Level3_Name, CC_Level4, CC_Level4_Name, CC_Level5, CC_Level5_Name, CC_Level6, CC_Level6_Name,  
								CC_Level7, CC_Level7_Name, CC_Level8, CC_Level8_Name, CC_Level9, CC_Level9_Name, CC_Level10, CC_Level10_Name, CC_Level11, CC_Level11_Name, 
								[ObjectNumber],
								[ExistInCSKT], getdate() LoadDateTime
			from				#CC
			where				[ExistInCSKT] = 1

		set identity_insert [dim].[CostCentre] off


