update      [H]
set         [H].[CC_Level1]              =  [CCH].[CC_L1], 
            [H].[CC_Level1_Name]         =  [CCH].[CC_L1_Name]
from        [dim].[CostCentre] (nolock) [H]
inner join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
   on       [H].[CostCentreCode] = [CCH].[LevelNode]
where       isnull([H].[CC_Level1],'') <> isnull([CCH].[CC_L1],'')

update      [H]
set         [H].[CC_Level2]              =  [CCH].[CC_L2], 
            [H].[CC_Level2_Name]         =  [CCH].[CC_L2_Name]
from        [dim].[CostCentre] (nolock) [H]
inner join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
   on       [H].[CostCentreCode] = [CCH].[LevelNode]
where       isnull([H].[CC_Level2],'') <> isnull([CCH].[CC_L2],'')

update      [H]
set         [H].[CC_Level3]              =  [CCH].[CC_L3], 
            [H].[CC_Level3_Name]         =  [CCH].[CC_L3_Name]
from        [dim].[CostCentre] (nolock) [H]
inner join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
   on       [H].[CostCentreCode] = [CCH].[LevelNode]
where       isnull([H].[CC_Level3],'') <> isnull([CCH].[CC_L3],'')

update      [H]
set         [H].[CC_Level4]              =  [CCH].[CC_L4], 
            [H].[CC_Level4_Name]         =  [CCH].[CC_L4_Name]
from        [dim].[CostCentre] (nolock) [H]
inner join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
   on       [H].[CostCentreCode] = [CCH].[LevelNode]
where       isnull([H].[CC_Level4],'') <> isnull([CCH].[CC_L4],'')

update      [H]
set         [H].[CC_Level5]              =  [CCH].[CC_L5], 
            [H].[CC_Level5_Name]         =  [CCH].[CC_L5_Name]
from        [dim].[CostCentre] (nolock) [H]
inner join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
   on       [H].[CostCentreCode] = [CCH].[LevelNode]
where       isnull([H].[CC_Level5],'') <> isnull([CCH].[CC_L5],'')

update      [H]
set         [H].[CC_Level6]              =  [CCH].[CC_L6], 
            [H].[CC_Level6_Name]         =  [CCH].[CC_L6_Name]
from        [dim].[CostCentre] (nolock) [H]
inner join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
   on       [H].[CostCentreCode] = [CCH].[LevelNode]
where       isnull([H].[CC_Level6],'') <> isnull([CCH].[CC_L6],'')

update      [H]
set         [H].[CC_Level7]              =  [CCH].[CC_L7], 
            [H].[CC_Level7_Name]         =  [CCH].[CC_L7_Name]
from        [dim].[CostCentre] (nolock) [H]
inner join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
   on       [H].[CostCentreCode] = [CCH].[LevelNode]
where       isnull([H].[CC_Level7],'') <> isnull([CCH].[CC_L7],'')

update      [H]
set         [H].[CC_Level8]              =  [CCH].[CC_L8], 
            [H].[CC_Level8_Name]         =  [CCH].[CC_L8_Name]
from        [dim].[CostCentre] (nolock) [H]
inner join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
   on       [H].[CostCentreCode] = [CCH].[LevelNode]
where       isnull([H].[CC_Level8],'') <> isnull([CCH].[CC_L8],'')

update      [H]
set         [H].[CC_Level9]              =  [CCH].[CC_L9], 
            [H].[CC_Level9_Name]         =  [CCH].[CC_L9_Name]
from        [dim].[CostCentre] (nolock) [H]
inner join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
   on       [H].[CostCentreCode] = [CCH].[LevelNode]
where       isnull([H].[CC_Level9],'') <> isnull([CCH].[CC_L9],'')

update      [H]
set         [H].[CC_Level10]              =  [CCH].[CC_L10], 
            [H].[CC_Level10_Name]         =  [CCH].[CC_L10_Name]
from        [dim].[CostCentre] (nolock) [H]
inner join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
   on       [H].[CostCentreCode] = [CCH].[LevelNode]
where       isnull([H].[CC_Level10],'') <> isnull([CCH].[CC_L10],'')

update      [H]
set         [H].[CC_Level11]              =  [CCH].[CC_L11], 
            [H].[CC_Level11_Name]         =  [CCH].[CC_L11_Name]
from        [dim].[CostCentre] (nolock) [H]
inner join  [staging].[CostCentre_Hierarchy] (nolock) [CCH]
   on       [H].[CostCentreCode] = [CCH].[LevelNode]
where       isnull([H].[CC_Level11],'') <> isnull([CCH].[CC_L11],'')