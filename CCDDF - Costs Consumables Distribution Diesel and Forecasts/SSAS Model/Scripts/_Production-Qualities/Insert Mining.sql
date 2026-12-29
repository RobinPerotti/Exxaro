insert into [fact].[MiningTran] (
[MiningDate]		
,[CompanyID]			
,[BusinessUnitID]	
,[ScenarioID]		
,[UnitOfMeasureID]	
,[KPIID]				
,[BusinessKey]		
,[Amount]			
,[LoadDate])
SELECT [Date]
      ,Bu.[BusinessUnitID]
      ,Co.CompanyID
      ,Sc.[ScenarioID]
      ,U.[UnitOfMeasureID]
      ,K.[KPIID]
      ,[BusinessKey]
      ,[Amount]
      ,getdate() [LoadDate]
  FROM [staging].[Mining] M
  left outer join [dim].[BusinessUnit] Bu
    on          M.BusinessUnit = Bu.BusinessUnitName
left outer join [dim].[Company] Co
    on          Bu.CompanyCode = Co.CompanyCode
left outer join [dim].[Scenario] Sc
    on          M.Scenario = Sc.Scenario
left outer join [dim].[UnitOfMeasure] U
    on          M.Unit = U.UnitOfMeasureCode
left outer join [dim].[ProductionKPI] K
    on          M.KPI = K.KPI
where Date > '2026-07-31'

insert into [fact].[MiningTran] (
[MiningDate]		
,[CompanyID]			
,[BusinessUnitID]	
,[ScenarioID]		
,[UnitOfMeasureID]	
,[KPIID]				
,[BusinessKey]		
,[Amount]			
,[LoadDate])
SELECT [MiningDate]
      ,Bu.[BusinessUnitID]
      ,Co.CompanyID
      ,Sc.[ScenarioID]
      ,U.[UnitOfMeasureID]
      ,K.[KPIID]
      ,[BusinessKey]
      ,[Amount]
      ,getdate() [LoadDate]
  FROM [staging].[Mining] M
  left outer join [dim].[BusinessUnit] Bu
    on          M.BusinessUnit = Bu.BusinessUnitName
left outer join [dim].[Company] Co
    on          Bu.CompanyCode = Co.CompanyCode
left outer join [dim].[Scenario] Sc
    on          M.Scenario = Sc.Scenario
left outer join [dim].[UnitOfMeasure] U
    on          M.Unit = U.UnitOfMeasureCode
left outer join [dim].[ProductionKPI] K
    on          M.KPI = K.KPI
where MiningDate > '2026-07-31'


truncate table [staging].[Mining]
truncate table  [fact].[MiningTran]
truncate table  [pending].[MiningTran]

select count(*)
from [staging].[Mining] 
    

select sum(C1)
from (
select count(*) C1
from [pending].[MiningTran]
union all select count(*) C1
from[fact].[MiningTran]) P