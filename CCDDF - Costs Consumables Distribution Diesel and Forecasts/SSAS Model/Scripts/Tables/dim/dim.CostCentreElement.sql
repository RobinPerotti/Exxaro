set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[CostCentreElement]
create table [dim].[CostCentreElement](
	[CC_CE_ID]			bigint identity(1,1) primary key,
	[CC_CE_Code]		nvarchar(200)			not null,
	[CostCentreID]		bigint					not null,
	[CostElementID]	bigint					not null,
	[CompanyID]			bigint					null,
	[BusinessUnitID]	bigint					null,
	[LoadDate]			datetime					default getdate(),
) on [PRIMARY]
go

create unique index idx_costcentreelement_unique_cc_ce_id
on [dim].[CostCentreElement] ([CC_CE_ID])

create nonclustered index ncidx_costcentreelement_cc_ce_code
on [dim].[CostCentreElement] ([CC_CE_Code])

create nonclustered index ncidx_costcentreelement_costcentreid
on [dim].[CostCentreElement] ([CostCentreID])

create nonclustered index ncidx_costcentreelement_costelementid
on [dim].[CostCentreElement] ([CostElementID])


--select cce.[CC_CE_ID], concat([CC].[CostCentre],'-',[CE].[CostElement]) [CC_CE_Code], CC.CostCentreID, CE.CostElementID
--into #CCETemp
--from [dim].[CostCentreElement] (nolock) cce
--left outer join	[dim].[CostCentre] (nolock) [CC]
--   on			cce.[CostCentreid]								=			[CC].[CostCentreid]
--left outer join	[dim].[CostElement] (nolock) [CE]
--   on			cce.[CostElementid]							=			[CE].[CostElementid]

--set identity_insert dim.CostCentreElement on

--insert into dim.CostCentreElement
--			([CC_CE_ID]		
--			,[CC_CE_Code]	
--			,[CostCentreID]	
--			,[CostElementID])
--select	[CC_CE_ID]		
--			,[CC_CE_Code]	
--			,[CostCentreID]	
--			,[CostElementID]
--into staging.CCENoElementID
--from		#CCETemp
--where costElementID is  null