--SELECT distinct concat('0000',Account) CostElement, ltrim(rtrim(right(Account_Alias, len(Account_Alias)-8))) CostElementDesc
update fact.Forecast
set Account = '405380', AccountAlias = '405380 - Safety Equipment and Clothing'
WHERE  (Customer = '405380')

update fact.Forecast
set Account = '000000', AccountAlias = 'Forecast Cost Element'
WHERE  Account is null

select distinct F.Entity CostCentre, isnull(replace(F.Entity_Alias, concat(F.Entity,' - '), ''),F.Entity) CostCentreName
into #CC
from fact.Forecast F
order by Entity

insert into dim.CostCentre (CostCentre, CostCentreName, CC_Node)
select distinct CC.CostCentre, CC.CostCentreName, CC.CostCentre CostCentreNode
from #CC CC
left outer join dim.CostCentre C
on CC.CostCentre = C.CostCentre
where C.CostCentre is null
drop table #CE

select distinct concat('0000',Account) CostElement, isnull(replace(AccountAlias, concat(Account,' - '),''),concat('0000',Account)) CostElementName
into #CE
from fact.Forecast F

insert into dim.CostElement (CostElement, CostElementName, CE_Node)
select CE.CostElement, CE.CostElementName, CE.CostElement CE_Node
from #CE CE
left outer join dim.CostElement E
on CE.CostElement = E.CostElement
where E.CostElement is null

--select * from dim.CostElement Where CostElementName like '%settle%'
--select * from dim.CostCentre where CostCentre = 'BC01'
--select * from dim.CostCentreElement where CostCentreID = 9708
drop table #CCE

insert into [RDM_Finance].[dim].[CostElement]([CostElement], [CostElementName], CE_Node)
select distinct CCE.CostElement, CCE.CostElementDesc, CCE.CostElement
from #CE CCE
left outer join [RDM_Finance].[dim].[CostElement] E
on CCE.CostElement = E.CostElement
where E.CostElement is null

insert into [RDM_Finance].[dim].[CostCentre] ([CostCentre], [CostCentreName], [CC_Node])
select CC.Entity, CC.Entity_Alias, CC.Entity CCNode
from #CC CC
left outer join [RDM_Finance].[dim].[CostCentre] C
on CC.Entity = C.CostCentre
where C.CostCentre is null


SELECT distinct F.Entity CostCentre, C.CostCentreID, concat('0000',F.Account) CostElement, E.CostElementID
into #CCE 
  FROM [RDM_Finance].[fact].[Forecast] F
left outer join dim.CostElement E
on concat('0000',F.Account) = E.CostElement
left outer join  dim.CostCentre C
on F.Entity = C.CostCentre

insert into dim.CostCentreElement
(CostCentreID, CC_Node, CostElementID, CE_Node)
select CCE.CostCentreID, CCE.CostCentre, CCE.CostElementID, CCE.CostElement
from #CCE CCE
left outer  join dim.CostCentreElement E
on CCE.CostCentreID = E.CostCentreID
and CCE.CostElementID = E.CostElementID
where E.CC_CE_ID is null





insert into [RDM_Finance].[dim].[CostCentreElement] ([CostCentreID]
      ,[CC_Node]
      ,[CC_Level1]
      ,[CC_Level1_Name]
      ,[CC_Level2]
      ,[CC_Level2_Name]
      ,[CC_Level3]
      ,[CC_Level3_Name]
      ,[CC_Level4]
      ,[CC_Level4_Name]
      ,[CC_Level5]
      ,[CC_Level5_Name]
      ,[CC_Level6]
      ,[CC_Level6_Name]
      ,[CC_Level7]
      ,[CC_Level7_Name]
      ,[CC_Level8]
      ,[CC_Level8_Name]
      ,[CC_Level9]
      ,[CC_Level9_Name]
      ,[CC_Level10]
      ,[CC_Level10_Name]
      ,[CC_Level11]
      ,[CC_Level11_Name]
      ,[CostElementID]
      ,[CE_Node]
      ,[CE_Level1]
      ,[CE_Level1_Name]
      ,[CE_Level2]
      ,[CE_Level2_Name]
      ,[CE_Level3]
      ,[CE_Level3_Name]
      ,[CE_Level4]
      ,[CE_Level4_Name]
      ,[CE_Level5]
      ,[CE_Level5_Name]
      ,[CE_Level6]
      ,[CE_Level6_Name]
      ,[CE_Level7]
      ,[CE_Level7_Name]
      ,[CE_Level8]
      ,[CE_Level8_Name]
      ,[CE_Level9]
      ,[CE_Level9_Name]
      ,[CE_Level10]
      ,[CE_Level10_Name]
      ,[CE_Level11]
      ,[CE_Level11_Name])
select distinct C.CostCentreID [CostCentreID]
      ,C.[CC_Node]
      ,C.[CC_Level1]
      ,C.[CC_Level1_Name]
      ,C.[CC_Level2]
      ,C.[CC_Level2_Name]
      ,C.[CC_Level3]
      ,C.[CC_Level3_Name]
      ,C.[CC_Level4]
      ,C.[CC_Level4_Name]
      ,C.[CC_Level5]
      ,C.[CC_Level5_Name]
      ,C.[CC_Level6]
      ,C.[CC_Level6_Name]
      ,C.[CC_Level7]
      ,C.[CC_Level7_Name]
      ,C.[CC_Level8]
      ,C.[CC_Level8_Name]
      ,C.[CC_Level9]
      ,C.[CC_Level9_Name]
      ,C.[CC_Level10]
      ,C.[CC_Level10_Name]
      ,C.[CC_Level11]
      ,C.[CC_Level11_Name]
      ,E.[CostElementID]
      ,E.[CE_Node]
      ,E.[CE_Level1]
      ,E.[CE_Level1_Name]
      ,E.[CE_Level2]
      ,E.[CE_Level2_Name]
      ,E.[CE_Level3]
      ,E.[CE_Level3_Name]
      ,E.[CE_Level4]
      ,E.[CE_Level4_Name]
      ,E.[CE_Level5]
      ,E.[CE_Level5_Name]
      ,E.[CE_Level6]
      ,E.[CE_Level6_Name]
      ,E.[CE_Level7]
      ,E.[CE_Level7_Name]
      ,E.[CE_Level8]
      ,E.[CE_Level8_Name]
      ,E.[CE_Level9]
      ,E.[CE_Level9_Name]
      ,E.[CE_Level10]
      ,E.[CE_Level10_Name]
      ,E.[CE_Level11]
      ,E.[CE_Level11_Name]
from #CCE CCE
left outer join [RDM_Finance].[dim].[CostElement] E
on CCE.CostElement = E.CostElement
left outer join [RDM_Finance].[dim].[CostCentre] C
on CCE.CostCentre = C.CostCentre
left outer join [RDM_Finance].[dim].[CostCentreElement] X
on E.CostElementID = X.CostElementID
and C.CostCentreID = X.CostCentreID
where X.CC_CE_ID is null



