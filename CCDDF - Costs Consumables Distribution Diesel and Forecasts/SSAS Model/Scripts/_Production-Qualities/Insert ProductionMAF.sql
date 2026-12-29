
INSERT INTO     [fact].[ProductionTranMAF]
               ([TranDate]
               ,[ReportDate]
               ,[CompanyID]
               ,[BusinessUnitID]
               ,[KPIID]
               ,[ProductID]
               ,[ScenarioID]
               ,[CategoryID]
               ,[UnitOfMeasureID]
               ,[Amount]
               ,[Quantity]
               ,[SourceLoadDate]
               ,[LoadDate])
SELECT          [ReportDate] [TranDate] 
               ,[ReportDate]
                ,5                                                           
                ,5                                                           
                ,K.[KPIID]                                   
                ,P.[ProductID] 
                ,Sc.[ScenarioID]                             
                ,C.[CategoryID]                              
                ,U.[UnitOfMeasureID]                         
                ,[Value]                                     
                ,0
                ,S.[LoadDate]
                ,getdate()
from            [staging].[MafubeProduction] S               
left outer join [dim].[ProductionKPI] K                      
    on          S.KPI = K.KPI
left outer join [dim].[UnitOfMeasure] U
    on          S.UnitOfMeasure = U.UnitOfMeasure
left outer join [dim].[ProductKPI] P
    on          S.[Product] = P.[ProductDisplay]
left outer join [dim].[Scenario] Sc
    on          S.Scenario = Sc.Scenario
left outer join [dim].[Category] C
    on          S.Category = C.CategoryName
where [ReportDate] <= '2026-09-30'

63916
  300
64216
select count(*) from [staging].[MafubeProduction]
select count(*) from [staging].[MafubeProduction]

truncate table [staging].[MafubeProduction] 
truncate table [pending].[ProductionTranMAF]
truncate table [fact].[ProductionTranMAF]

INSERT INTO     [pending].[ProductionTranMAF]
               ([TranDate]
               ,[ReportDate]
               ,[CompanyID]
               ,[BusinessUnitID]
               ,[KPIID]
               ,[ProductID]
               ,[ScenarioID]
               ,[CategoryID]
               ,[UnitOfMeasureID]
               ,[Amount]
               ,[Quantity]
               ,[SourceLoadDate]
               ,[LoadDate])
SELECT          [ReportDate] 
                ,[ReportDate]                                
                ,5                                                           
                ,5                                                           
                ,K.[KPIID]                                   
                ,P.[ProductID]                               
                ,Sc.[ScenarioID]                             
                ,C.[CategoryID]                              
                ,U.[UnitOfMeasureID]                         
                ,[Value]                                     
                ,0
                ,S.[LoadDate]
                ,getdate()
from            [staging].[MafubeProduction] S               
left outer join [dim].[ProductionKPI] K                      
    on          S.KPI = K.KPI
left outer join [dim].[UnitOfMeasure] U
    on          S.UnitOfMeasure = U.UnitOfMeasure
left outer join [dim].[ProductKPI] P
    on          S.[Product] = P.[ProductDisplay]
left outer join [dim].[Scenario] Sc
    on          S.Scenario = Sc.Scenario
left outer join [dim].[Category] C
    on          S.Category = C.CategoryName
where [ReportDate] > '2026-09-30'

--112533
--63714

--select distinct [UnitOfMeasure]
--from [staging].[MafubeProduction]

--update [staging].[MafubeProduction]
--set UnitOfMeasure = 'PERC'
--where UnitOfMeasure = '%' and len(UnitofMeasure) = 1



truncate table [staging].[MafubeProduction] 
truncate table [pending].[ProductionTranMAF]
truncate table [fact].[ProductionTranMAF]


select count(*)
from [staging].[MafubeProduction] 
    

select sum(C1)
from (
select count(*) C1
from [pending].[ProductionTranMAF]
union all select count(*) C1
from[fact].[ProductionTranMAF]) P


select *
from [staging].[MafubeProduction]
order by reportdate desc
