update      [H]
set         [H].[CE_Level1]              =  [CCH].[CE_L1], 
            [H].[CE_Level1_Name]         =  [CCH].[CE_L1_Name]
from        [dim].[CostElement] (nolock) [H]
inner join  [staging].[CostElement_Hierarchy] (nolock) [CCH]
   on       [H].[CostElementCode] = [CCH].[LevelNode]
where       isnull([H].[CE_Level1],'') <> isnull([CCH].[CE_L1],'')

update      [H]
set         [H].[CE_Level2]              =  [CCH].[CE_L2], 
            [H].[CE_Level2_Name]         =  [CCH].[CE_L2_Name]
from        [dim].[CostElement] (nolock) [H]
inner join  [staging].[CostElement_Hierarchy] (nolock) [CCH]
   on       [H].[CostElementCode] = [CCH].[LevelNode]
where       isnull([H].[CE_Level2],'') <> isnull([CCH].[CE_L2],'')

update      [H]
set         [H].[CE_Level3]              =  [CCH].[CE_L3], 
            [H].[CE_Level3_Name]         =  [CCH].[CE_L3_Name]
from        [dim].[CostElement] (nolock) [H]
inner join  [staging].[CostElement_Hierarchy] (nolock) [CCH]
   on       [H].[CostElementCode] = [CCH].[LevelNode]
where       isnull([H].[CE_Level3],'') <> isnull([CCH].[CE_L3],'')

update      [H]
set         [H].[CE_Level4]              =  [CCH].[CE_L4], 
            [H].[CE_Level4_Name]         =  [CCH].[CE_L4_Name]
from        [dim].[CostElement] (nolock) [H]
inner join  [staging].[CostElement_Hierarchy] (nolock) [CCH]
   on       [H].[CostElementCode] = [CCH].[LevelNode]
where       isnull([H].[CE_Level4],'') <> isnull([CCH].[CE_L4],'')

update      [H]
set         [H].[CE_Level5]              =  [CCH].[CE_L5], 
            [H].[CE_Level5_Name]         =  [CCH].[CE_L5_Name]
from        [dim].[CostElement] (nolock) [H]
inner join  [staging].[CostElement_Hierarchy] (nolock) [CCH]
   on       [H].[CostElementCode] = [CCH].[LevelNode]
where       isnull([H].[CE_Level5],'') <> isnull([CCH].[CE_L5],'')

update      [H]
set         [H].[CE_Level6]              =  [CCH].[CE_L6], 
            [H].[CE_Level6_Name]         =  [CCH].[CE_L6_Name]
from        [dim].[CostElement] (nolock) [H]
inner join  [staging].[CostElement_Hierarchy] (nolock) [CCH]
   on       [H].[CostElementCode] = [CCH].[LevelNode]
where       isnull([H].[CE_Level6],'') <> isnull([CCH].[CE_L6],'')

update      [H]
set         [H].[CE_Level7]              =  [CCH].[CE_L7], 
            [H].[CE_Level7_Name]         =  [CCH].[CE_L7_Name]
from        [dim].[CostElement] (nolock) [H]
inner join  [staging].[CostElement_Hierarchy] (nolock) [CCH]
   on       [H].[CostElementCode] = [CCH].[LevelNode]
where       isnull([H].[CE_Level7],'') <> isnull([CCH].[CE_L7],'')

update      [H]
set         [H].[CE_Level8]              =  [CCH].[CE_L8], 
            [H].[CE_Level8_Name]         =  [CCH].[CE_L8_Name]
from        [dim].[CostElement] (nolock) [H]
inner join  [staging].[CostElement_Hierarchy] (nolock) [CCH]
   on       [H].[CostElementCode] = [CCH].[LevelNode]
where       isnull([H].[CE_Level8],'') <> isnull([CCH].[CE_L8],'')

update      [H]
set         [H].[CE_Level9]              =  [CCH].[CE_L9], 
            [H].[CE_Level9_Name]         =  [CCH].[CE_L9_Name]
from        [dim].[CostElement] (nolock) [H]
inner join  [staging].[CostElement_Hierarchy] (nolock) [CCH]
   on       [H].[CostElementCode] = [CCH].[LevelNode]
where       isnull([H].[CE_Level9],'') <> isnull([CCH].[CE_L9],'')

update      [H]
set         [H].[CE_Level10]              =  [CCH].[CE_L10], 
            [H].[CE_Level10_Name]         =  [CCH].[CE_L10_Name]
from        [dim].[CostElement] (nolock) [H]
inner join  [staging].[CostElement_Hierarchy] (nolock) [CCH]
   on       [H].[CostElementCode] = [CCH].[LevelNode]
where       isnull([H].[CE_Level10],'') <> isnull([CCH].[CE_L10],'')

update      [H]
set         [H].[CE_Level11]              =  [CCH].[CE_L11], 
            [H].[CE_Level11_Name]         =  [CCH].[CE_L11_Name]
from        [dim].[CostElement] (nolock) [H]
inner join  [staging].[CostElement_Hierarchy] (nolock) [CCH]
   on       [H].[CostElementCode] = [CCH].[LevelNode]
where       isnull([H].[CE_Level11],'') <> isnull([CCH].[CE_L11],'')

