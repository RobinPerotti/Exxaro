select       [BU]
            ,[Year]
            ,[Type]
            ,[CostElement]
            ,[CostElement Name]
            ,sum([value_HFM])   TotalHFM
            ,sum([value_SAP])   TotalSAP
from         [dbo].[Recon_CostElementData]
where        [Type]     =   'Actual'
group by     [BU]
            ,[Year]
            ,[Type]
            ,[CostElement]
            ,[CostElement Name]
order by     [Year]
            ,[BU]
            ,[Type]
            ,[CostElement]

select count(*) from dbo.COSS
select count(*) from dbo.COSP