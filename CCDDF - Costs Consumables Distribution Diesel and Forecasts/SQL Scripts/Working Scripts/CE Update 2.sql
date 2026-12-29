SELECT [H].CC_L1, [CCH].[CC_Level1], [H].CC_L1_Name, [CCH].[CC_Level1_Description]
from  [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
--where left(LevelNode,2),'') <> isnull(left(CC_L2,2)
where [H].CC_L1<> [CCH].[CC_Level1]

--select [H].*
--from  [staging].[CCHeir] (nolock) [H]
--left outer join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
--   on             [H].[CostCentre] = [CCH].[LevelNode]
--where [CCH].[LevelNode] is null
update      [H]
set         [H].CC_L1         =  [CCH].[CC_Level1], 
            [H].CC_L1_Name    =  [CCH].[CC_Level1_Description]
from        [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
where       isnull([H].CC_L1,'') <> isnull([CCH].[CC_Level1],'')

update      [H]
set         [H].CC_L2         =  [CCH].[CC_Level2], 
            [H].CC_L2_Name    =  [CCH].[CC_Level2_Description]
from        [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
where       isnull([H].CC_L2,'') <> isnull([CCH].[CC_Level2],'')

update      [H]
set         [H].CC_L3         =  [CCH].[CC_Level3], 
            [H].CC_L3_Name    =  [CCH].[CC_Level3_Description]
from        [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
where       isnull([H].CC_L3,'') <> isnull([CCH].[CC_Level3],'')

update      [H]
set         [H].CC_L4         =  [CCH].[CC_Level4], 
            [H].CC_L4_Name    =  [CCH].[CC_Level4_Description]
from        [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
where       isnull([H].CC_L4,'') <> isnull([CCH].[CC_Level4],'')

update      [H]
set         [H].CC_L5         =  [CCH].[CC_Level5], 
            [H].CC_L5_Name    =  [CCH].[CC_Level5_Description]
from        [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
where       isnull([H].CC_L5,'') <> isnull([CCH].[CC_Level5],'')

update      [H]
set         [H].CC_L6         =  [CCH].[CC_Level6], 
            [H].CC_L6_Name    =  [CCH].[CC_Level6_Description]
from        [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
where       isnull([H].CC_L6,'') <> isnull([CCH].[CC_Level6],'')

update      [H]
set         [H].CC_L7         =  [CCH].[CC_Level7], 
            [H].CC_L7_Name    =  [CCH].[CC_Level7_Description]
from        [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
where       isnull([H].CC_L7,'') <> isnull([CCH].[CC_Level7],'')

update      [H]
set         [H].CC_L8         =  [CCH].[CC_Level8], 
            [H].CC_L8_Name    =  [CCH].[CC_Level8_Description]
from        [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
where       isnull([H].CC_L8,'') <> isnull([CCH].[CC_Level8],'')

update      [H]
set         [H].CC_L9         =  [CCH].[CC_Level9], 
            [H].CC_L9_Name    =  [CCH].[CC_Level9_Description]
from        [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
where       isnull([H].CC_L9,'') <> isnull([CCH].[CC_Level9],'')

update      [H]
set         [H].CC_L10         =  [CCH].[CC_Level10], 
            [H].CC_L10_Name    =  [CCH].[CC_Level10_Description]
from        [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
where       isnull([H].CC_L10,'') <> isnull([CCH].[CC_Level10],'')

update      [H]
set         [H].CC_L11         =  [CCH].[CC_Level11], 
            [H].CC_L11_Name    =  [CCH].[CC_Level11_Description]
from        [staging].[CostCentre_Hierarchy] (nolock) [H]
inner join  [staging].[CCHeir] (nolock) [CCH]
   on       [H].[LevelNode] = [CCH].[CostCentre]
where       isnull([H].CC_L11,'') <> isnull([CCH].[CC_Level11],'')