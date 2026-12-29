select      *
from        [staging].[CostElemengtHeirarchyDescription]
where       [HeirarchyLevel] = 1), CTE2 as
    (select      *
     from        [staging].[CostElemengtHeirarchyDescription]
     where       [HeirarchyLevel] = 2), CTE3 as
        (select      *
         from        [staging].[CostElemengtHeirarchyDescription]
         where       [HeirarchyLevel] = 3), CTE4 as
            (select      *
             from        [staging].[CostElemengtHeirarchyDescription]
             where       [HeirarchyLevel] = 4), CTE5 as
                (select      *
                 from        [staging].[CostElemengtHeirarchyDescription]
                 where       [HeirarchyLevel] = 5), CTE6 as
                    (select      *
                     from        [staging].[CostElemengtHeirarchyDescription]
                     where       [HeirarchyLevel] = 6), CTE7 as
                        (select      *
                         from        [staging].[CostElemengtHeirarchyDescription]
                         where       [HeirarchyLevel] = 7), CTE8 as
                            (select      *
                             from        [staging].[CostElemengtHeirarchyDescription]
                             where       [HeirarchyLevel] = 8), CTE9 as
                                (select      *
                                 from        [staging].[CostElemengtHeirarchyDescription]
                                 where       [HeirarchyLevel] = 9), CTE10 as
                                    (select      *
                                     from        [staging].[CostElemengtHeirarchyDescription]
                                     where       [HeirarchyLevel] = 10), CTE11 as
                                        (select      *
                                         from        [staging].[CostElemengtHeirarchyDescription]
                                         where       [HeirarchyLevel] = 11), CTE12 as
    SELECT lvl1.[MANDT], lvl1.[CONTROLLING_AREA], lvl1.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION], lvl2.[LEVEL_NODE] [LEVEL2], 
                      lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION], lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION], lvl4.[LEVEL_NODE] [LEVEL4], 
                      lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION], lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION], lvl6.[LEVEL_NODE] [LEVEL6], 
                      lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION], lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION], lvl8.[LEVEL_NODE] [LEVEL8], 
                      lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION], lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION], lvl10.[LEVEL_NODE] [LEVEL10], 
                      lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION], lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]
    FROM     CTE1 lvl1 LEFT OUTER JOIN
                      CTE2 lvl2 ON lvl1.[MANDT] = lvl2.[MANDT] AND lvl1.[LEVEL_NODE] = lvl2.[PARENT] LEFT OUTER JOIN
                      CTE3 lvl3 ON lvl2.[MANDT] = lvl3.[MANDT] AND lvl2.[LEVEL_NODE] = lvl3.[PARENT] LEFT OUTER JOIN
                      CTE4 lvl4 ON lvl3.[MANDT] = lvl4.[MANDT] AND lvl3.[LEVEL_NODE] = lvl4.[PARENT] LEFT OUTER JOIN
                      CTE5 lvl5 ON lvl4.[MANDT] = lvl5.[MANDT] AND lvl4.[LEVEL_NODE] = lvl5.[PARENT] LEFT OUTER JOIN
                      CTE6 lvl6 ON lvl5.[MANDT] = lvl6.[MANDT] AND lvl5.[LEVEL_NODE] = lvl6.[PARENT] LEFT OUTER JOIN
                      CTE7 lvl7 ON lvl6.[MANDT] = lvl7.[MANDT] AND lvl6.[LEVEL_NODE] = lvl7.[PARENT] LEFT OUTER JOIN
                      CTE8 lvl8 ON lvl7.[MANDT] = lvl8.[MANDT] AND lvl7.[LEVEL_NODE] = lvl8.[PARENT] LEFT OUTER JOIN
                      CTE9 lvl9 ON lvl8.[MANDT] = lvl9.[MANDT] AND lvl8.[LEVEL_NODE] = lvl9.[PARENT] LEFT OUTER JOIN
                      CTE10 lvl10 ON lvl9.[MANDT] = lvl10.[MANDT] AND lvl9.[LEVEL_NODE] = lvl10.[PARENT] LEFT OUTER JOIN
                      CTE11 lvl11 ON lvl10.[MANDT] = lvl11.[MANDT] AND lvl10.[LEVEL_NODE] = lvL11.[PARENT]
UNION ALL
SELECT lvl1.[MANDT], lvl1.[CONTROLLING_AREA], lvl2.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION], lvl2.[LEVEL_NODE] [LEVEL2], 
                  lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION], lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION], lvl4.[LEVEL_NODE] [LEVEL4], 
                  lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION], lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION], lvl6.[LEVEL_NODE] [LEVEL6], 
                  lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION], lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION], lvl8.[LEVEL_NODE] [LEVEL8], 
                  lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION], lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION], lvl10.[LEVEL_NODE] [LEVEL10], 
                  lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION], lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]
FROM     CTE1 lvl1 LEFT OUTER JOIN
                  CTE2 lvl2 ON lvl1.[MANDT] = lvl2.[MANDT] AND lvl1.[LEVEL_NODE] = lvl2.[PARENT] LEFT OUTER JOIN
                  CTE3 lvl3 ON lvl2.[MANDT] = lvl3.[MANDT] AND lvl2.[LEVEL_NODE] = lvl3.[PARENT] LEFT OUTER JOIN
                  CTE4 lvl4 ON lvl3.[MANDT] = lvl4.[MANDT] AND lvl3.[LEVEL_NODE] = lvl4.[PARENT] LEFT OUTER JOIN
                  CTE5 lvl5 ON lvl4.[MANDT] = lvl5.[MANDT] AND lvl4.[LEVEL_NODE] = lvl5.[PARENT] LEFT OUTER JOIN
                  CTE6 lvl6 ON lvl5.[MANDT] = lvl6.[MANDT] AND lvl5.[LEVEL_NODE] = lvl6.[PARENT] LEFT OUTER JOIN
                  CTE7 lvl7 ON lvl6.[MANDT] = lvl7.[MANDT] AND lvl6.[LEVEL_NODE] = lvl7.[PARENT] LEFT OUTER JOIN
                  CTE8 lvl8 ON lvl7.[MANDT] = lvl8.[MANDT] AND lvl7.[LEVEL_NODE] = lvl8.[PARENT] LEFT OUTER JOIN
                  CTE9 lvl9 ON lvl8.[MANDT] = lvl9.[MANDT] AND lvl8.[LEVEL_NODE] = lvl9.[PARENT] LEFT OUTER JOIN
                  CTE10 lvl10 ON lvl9.[MANDT] = lvl10.[MANDT] AND lvl9.[LEVEL_NODE] = lvl10.[PARENT] LEFT OUTER JOIN
                  CTE11 lvl11 ON lvl10.[MANDT] = lvl11.[MANDT] AND lvl10.[LEVEL_NODE] = lvL11.[PARENT]
WHERE  lvl2.[Level] = 2
UNION ALL
SELECT lvl1.[MANDT], lvl1.[CONTROLLING_AREA], lvl3.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION], lvl2.[LEVEL_NODE] [LEVEL2], 
                  lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION], lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION], lvl4.[LEVEL_NODE] [LEVEL4], 
                  lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION], lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION], lvl6.[LEVEL_NODE] [LEVEL6], 
                  lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION], lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION], lvl8.[LEVEL_NODE] [LEVEL8], 
                  lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION], lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION], lvl10.[LEVEL_NODE] [LEVEL10], 
                  lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION], lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]
FROM     CTE1 lvl1 LEFT OUTER JOIN
                  CTE2 lvl2 ON lvl1.[MANDT] = lvl2.[MANDT] AND lvl1.[LEVEL_NODE] = lvl2.[PARENT] LEFT OUTER JOIN
                  CTE3 lvl3 ON lvl2.[MANDT] = lvl3.[MANDT] AND lvl2.[LEVEL_NODE] = lvl3.[PARENT] LEFT OUTER JOIN
                  CTE4 lvl4 ON lvl3.[MANDT] = lvl4.[MANDT] AND lvl3.[LEVEL_NODE] = lvl4.[PARENT] LEFT OUTER JOIN
                  CTE5 lvl5 ON lvl4.[MANDT] = lvl5.[MANDT] AND lvl4.[LEVEL_NODE] = lvl5.[PARENT] LEFT OUTER JOIN
                  CTE6 lvl6 ON lvl5.[MANDT] = lvl6.[MANDT] AND lvl5.[LEVEL_NODE] = lvl6.[PARENT] LEFT OUTER JOIN
                  CTE7 lvl7 ON lvl6.[MANDT] = lvl7.[MANDT] AND lvl6.[LEVEL_NODE] = lvl7.[PARENT] LEFT OUTER JOIN
                  CTE8 lvl8 ON lvl7.[MANDT] = lvl8.[MANDT] AND lvl7.[LEVEL_NODE] = lvl8.[PARENT] LEFT OUTER JOIN
                  CTE9 lvl9 ON lvl8.[MANDT] = lvl9.[MANDT] AND lvl8.[LEVEL_NODE] = lvl9.[PARENT] LEFT OUTER JOIN
                  CTE10 lvl10 ON lvl9.[MANDT] = lvl10.[MANDT] AND lvl9.[LEVEL_NODE] = lvl10.[PARENT] LEFT OUTER JOIN
                  CTE11 lvl11 ON lvl10.[MANDT] = lvl11.[MANDT] AND lvl10.[LEVEL_NODE] = lvL11.[PARENT]
WHERE  lvl3.[Level] = 3
UNION ALL
SELECT lvl1.[MANDT], lvl1.[CONTROLLING_AREA], lvl4.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION], lvl2.[LEVEL_NODE] [LEVEL2], 
                  lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION], lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION], lvl4.[LEVEL_NODE] [LEVEL4], 
                  lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION], lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION], lvl6.[LEVEL_NODE] [LEVEL6], 
                  lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION], lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION], lvl8.[LEVEL_NODE] [LEVEL8], 
                  lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION], lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION], lvl10.[LEVEL_NODE] [LEVEL10], 
                  lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION], lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]
FROM     CTE1 lvl1 LEFT OUTER JOIN
                  CTE2 lvl2 ON lvl1.[MANDT] = lvl2.[MANDT] AND lvl1.[LEVEL_NODE] = lvl2.[PARENT] LEFT OUTER JOIN
                  CTE3 lvl3 ON lvl2.[MANDT] = lvl3.[MANDT] AND lvl2.[LEVEL_NODE] = lvl3.[PARENT] LEFT OUTER JOIN
                  CTE4 lvl4 ON lvl3.[MANDT] = lvl4.[MANDT] AND lvl3.[LEVEL_NODE] = lvl4.[PARENT] LEFT OUTER JOIN
                  CTE5 lvl5 ON lvl4.[MANDT] = lvl5.[MANDT] AND lvl4.[LEVEL_NODE] = lvl5.[PARENT] LEFT OUTER JOIN
                  CTE6 lvl6 ON lvl5.[MANDT] = lvl6.[MANDT] AND lvl5.[LEVEL_NODE] = lvl6.[PARENT] LEFT OUTER JOIN
                  CTE7 lvl7 ON lvl6.[MANDT] = lvl7.[MANDT] AND lvl6.[LEVEL_NODE] = lvl7.[PARENT] LEFT OUTER JOIN
                  CTE8 lvl8 ON lvl7.[MANDT] = lvl8.[MANDT] AND lvl7.[LEVEL_NODE] = lvl8.[PARENT] LEFT OUTER JOIN
                  CTE9 lvl9 ON lvl8.[MANDT] = lvl9.[MANDT] AND lvl8.[LEVEL_NODE] = lvl9.[PARENT] LEFT OUTER JOIN
                  CTE10 lvl10 ON lvl9.[MANDT] = lvl10.[MANDT] AND lvl9.[LEVEL_NODE] = lvl10.[PARENT] LEFT OUTER JOIN
                  CTE11 lvl11 ON lvl10.[MANDT] = lvl11.[MANDT] AND lvl10.[LEVEL_NODE] = lvL11.[PARENT]
WHERE  lvl4.[Level] = 4
UNION ALL
SELECT lvl1.[MANDT], lvl1.[CONTROLLING_AREA], lvl5.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION], lvl2.[LEVEL_NODE] [LEVEL2], 
                  lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION], lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION], lvl4.[LEVEL_NODE] [LEVEL4], 
                  lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION], lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION], lvl6.[LEVEL_NODE] [LEVEL6], 
                  lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION], lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION], lvl8.[LEVEL_NODE] [LEVEL8], 
                  lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION], lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION], lvl10.[LEVEL_NODE] [LEVEL10], 
                  lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION], lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]
FROM     CTE1 lvl1 LEFT OUTER JOIN
                  CTE2 lvl2 ON lvl1.[MANDT] = lvl2.[MANDT] AND lvl1.[LEVEL_NODE] = lvl2.[PARENT] LEFT OUTER JOIN
                  CTE3 lvl3 ON lvl2.[MANDT] = lvl3.[MANDT] AND lvl2.[LEVEL_NODE] = lvl3.[PARENT] LEFT OUTER JOIN
                  CTE4 lvl4 ON lvl3.[MANDT] = lvl4.[MANDT] AND lvl3.[LEVEL_NODE] = lvl4.[PARENT] LEFT OUTER JOIN
                  CTE5 lvl5 ON lvl4.[MANDT] = lvl5.[MANDT] AND lvl4.[LEVEL_NODE] = lvl5.[PARENT] LEFT OUTER JOIN
                  CTE6 lvl6 ON lvl5.[MANDT] = lvl6.[MANDT] AND lvl5.[LEVEL_NODE] = lvl6.[PARENT] LEFT OUTER JOIN
                  CTE7 lvl7 ON lvl6.[MANDT] = lvl7.[MANDT] AND lvl6.[LEVEL_NODE] = lvl7.[PARENT] LEFT OUTER JOIN
                  CTE8 lvl8 ON lvl7.[MANDT] = lvl8.[MANDT] AND lvl7.[LEVEL_NODE] = lvl8.[PARENT] LEFT OUTER JOIN
                  CTE9 lvl9 ON lvl8.[MANDT] = lvl9.[MANDT] AND lvl8.[LEVEL_NODE] = lvl9.[PARENT] LEFT OUTER JOIN
                  CTE10 lvl10 ON lvl9.[MANDT] = lvl10.[MANDT] AND lvl9.[LEVEL_NODE] = lvl10.[PARENT] LEFT OUTER JOIN
                  CTE11 lvl11 ON lvl10.[MANDT] = lvl11.[MANDT] AND lvl10.[LEVEL_NODE] = lvL11.[PARENT]
WHERE  lvl5.[Level] = 5
UNION ALL
SELECT lvl1.[MANDT], lvl1.[CONTROLLING_AREA], lvl6.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION], lvl2.[LEVEL_NODE] [LEVEL2], 
                  lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION], lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION], lvl4.[LEVEL_NODE] [LEVEL4], 
                  lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION], lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION], lvl6.[LEVEL_NODE] [LEVEL6], 
                  lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION], lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION], lvl8.[LEVEL_NODE] [LEVEL8], 
                  lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION], lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION], lvl10.[LEVEL_NODE] [LEVEL10], 
                  lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION], lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]
FROM     CTE1 lvl1 LEFT OUTER JOIN
                  CTE2 lvl2 ON lvl1.[MANDT] = lvl2.[MANDT] AND lvl1.[LEVEL_NODE] = lvl2.[PARENT] LEFT OUTER JOIN
                  CTE3 lvl3 ON lvl2.[MANDT] = lvl3.[MANDT] AND lvl2.[LEVEL_NODE] = lvl3.[PARENT] LEFT OUTER JOIN
                  CTE4 lvl4 ON lvl3.[MANDT] = lvl4.[MANDT] AND lvl3.[LEVEL_NODE] = lvl4.[PARENT] LEFT OUTER JOIN
                  CTE5 lvl5 ON lvl4.[MANDT] = lvl5.[MANDT] AND lvl4.[LEVEL_NODE] = lvl5.[PARENT] LEFT OUTER JOIN
                  CTE6 lvl6 ON lvl5.[MANDT] = lvl6.[MANDT] AND lvl5.[LEVEL_NODE] = lvl6.[PARENT] LEFT OUTER JOIN
                  CTE7 lvl7 ON lvl6.[MANDT] = lvl7.[MANDT] AND lvl6.[LEVEL_NODE] = lvl7.[PARENT] LEFT OUTER JOIN
                  CTE8 lvl8 ON lvl7.[MANDT] = lvl8.[MANDT] AND lvl7.[LEVEL_NODE] = lvl8.[PARENT] LEFT OUTER JOIN
                  CTE9 lvl9 ON lvl8.[MANDT] = lvl9.[MANDT] AND lvl8.[LEVEL_NODE] = lvl9.[PARENT] LEFT OUTER JOIN
                  CTE10 lvl10 ON lvl9.[MANDT] = lvl10.[MANDT] AND lvl9.[LEVEL_NODE] = lvl10.[PARENT] LEFT OUTER JOIN
                  CTE11 lvl11 ON lvl10.[MANDT] = lvl11.[MANDT] AND lvl10.[LEVEL_NODE] = lvL11.[PARENT]
WHERE  lvl6.[Level] = 6