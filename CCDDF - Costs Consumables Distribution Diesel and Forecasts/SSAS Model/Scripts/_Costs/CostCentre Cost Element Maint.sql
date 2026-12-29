select            H.*
from					[staging].[CostCentre_Hierarchy]	(nolock) H
inner join	dim.CostCentre (nolock) CC
   on             H.[CC_L1] = CC.CostCentre
where             CC.CostCentre is null

update      CC
  set       [CC_Node]         =  H.[CC_L1],
            [CC_Level1]       =  H.[CC_L1],
            [CC_Level1_Name]  =  H.[CC_L1_Name],
            [CC_Level2]       =  H.[CC_L2],
            [CC_Level2_Name]  =  H.[CC_L2_Name],
            [CC_Level3]       =  H.[CC_L3],
            [CC_Level3_Name]  =  H.[CC_L3_Name],
            [CC_Level4]       =  H.[CC_L4],
            [CC_Level4_Name]  =  H.[CC_L4_Name],
            [CC_Level5]       =  H.[CC_L5],
            [CC_Level5_Name]  =  H.[CC_L5_Name],
            [CC_Level6]       =  H.[CC_L6],
            [CC_Level6_Name]  =  H.[CC_L6_Name],
            [CC_Level7]       =  H.[CC_L7],
            [CC_Level7_Name]  =  H.[CC_L7_Name],
            [CC_Level8]       =  H.[CC_L8],
            [CC_Level8_Name]  =  H.[CC_L8_Name],
            [CC_Level9]       =  H.[CC_L9],
            [CC_Level9_Name]  =  H.[CC_L9_Name],
            [CC_Level10]      =  H.[CC_L10],
            [CC_Level10_Name] =  H.[CC_L10_Name],
            [CC_Level11]      =  H.[CC_L11],
            [CC_Level11_Name] =  H.[CC_L11_Name]
--select CC.*
from        dim.CostCentre CC
inner join  [staging].[CostCentre_Hierarchy]	(nolock) H
   on       H.LevelNode         =  CC.CostCentre


select            H.*
into              #CE
from					[staging].[CostElement_Hierarchy]	(nolock) H
left outer join	dim.CostElement (nolock) CE
   on             H.[LevelNode] = CE.CostElement
where             CE.CostElement is null

INSERT INTO [dim].[CostElement]
           ([CostElement]
           ,[CostElementName]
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
           ,[CE_Level11_Name]
           ,[LoadDate])
select      LevelNode
           ,LevelNode
           ,LevelNode
           ,[CE_L1]
           ,[CE_L1_Name]
           ,[CE_L2]
           ,[CE_L2_Name]
           ,[CE_L3]
           ,[CE_L3_Name]
           ,[CE_L4]
           ,[CE_L4_Name]
           ,[CE_L5]
           ,[CE_L5_Name]
           ,[CE_L6]
           ,[CE_L6_Name]
           ,[CE_L7]
           ,[CE_L7_Name]
           ,[CE_L8]
           ,[CE_L8_Name]
           ,[CE_L9]
           ,[CE_L9_Name]
           ,[CE_L10]
           ,[CE_L10_Name]
           ,[CE_L11]
           ,[CE_L11_Name]
           ,getdate()
from #CE


select CostCentre
from dim.CostCentre (nolock)CC
left outer join [dim].[CostCentreElement] (nolock) CCE
on CC.CostCentreID = CCE.CostCentreID
where CCE.CostCentreID is null


update      CE
  set       [CE_Node]         =  H.[CE_L1],
            [CE_Level1]       =  H.[CE_L1],
            [CE_Level1_Name]  =  H.[CE_L1_Name],
            [CE_Level2]       =  H.[CE_L2],
            [CE_Level2_Name]  =  H.[CE_L2_Name],
            [CE_Level3]       =  H.[CE_L3],
            [CE_Level3_Name]  =  H.[CE_L3_Name],
            [CE_Level4]       =  H.[CE_L4],
            [CE_Level4_Name]  =  H.[CE_L4_Name],
            [CE_Level5]       =  H.[CE_L5],
            [CE_Level5_Name]  =  H.[CE_L5_Name],
            [CE_Level6]       =  H.[CE_L6],
            [CE_Level6_Name]  =  H.[CE_L6_Name],
            [CE_Level7]       =  H.[CE_L7],
            [CE_Level7_Name]  =  H.[CE_L7_Name],
            [CE_Level8]       =  H.[CE_L8],
            [CE_Level8_Name]  =  H.[CE_L8_Name],
            [CE_Level9]       =  H.[CE_L9],
            [CE_Level9_Name]  =  H.[CE_L9_Name],
            [CE_Level10]      =  H.[CE_L10],
            [CE_Level10_Name] =  H.[CE_L10_Name],
            [CE_Level11]      =  H.[CE_L11],
            [CE_Level11_Name] =  H.[CE_L11_Name]
--select CE.*
from        dim.CostElement CE
inner join  [staging].[CostElement_Hierarchy]	(nolock) H
   on       H.LevelNode         =  CE.CostElement


   