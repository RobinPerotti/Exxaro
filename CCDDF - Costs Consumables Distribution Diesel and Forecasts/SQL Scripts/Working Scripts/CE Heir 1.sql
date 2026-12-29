INSERT INTO staging.CostElement_Hierarchy
                  (Client, ControllingArea, RootSetname, LevelNode, CE_L1, CE_L1_Name, CE_L2, CE_L2_Name, CE_L3, CE_L3_Name, CE_L4, CE_L4_Name, CE_L5, CE_L5_Name, CE_L6, CE_L6_Name, CE_L7, CE_L7_Name, CE_L8, CE_L8_Name, CE_L9, CE_L9_Name, CE_L10, 
                  CE_L10_Name, CE_L11, CE_L11_Name, LeafNode)
SELECT '100', 'IM01' AS Expr2, CE_Level1 x, CostElement AS Expr1, CE_Level1, CE_Level1_Description, CE_Level2, CE_Level2_Description, CE_Level3, CE_Level3_Description, CE_Level4, CE_Level4_Description, CE_Level5, CE_Level5_Description, CE_Level6, 
                  CE_Level6_Description, CE_Level7, CE_Level7_Description, CE_Level8, CE_Level8_Description, CE_Level9, CE_Level9_Description, CE_Level10, CE_Level10_Description, CE_Level11, CE_Level11_Description, CostElement
FROM     staging.CEHeir

select distinct CostElementCode
into #CE
from fact.CostTranDet (nolock) D
inner join dim.CostElement (nolock) CE
on D.CostElementID = CE.CostElementID

INSERT INTO staging.CostElement_Hierarchy
                  (Client, ControllingArea, LevelNode, LeafNode)
select '100', 'IM01', CostElementCode, CostElementCode
from #CE C
left outer join staging.CostElement_Hierarchy (nolock) CEH
on C.CostElementCode = CEH.LevelNode
where CEH.LevelNode is null


