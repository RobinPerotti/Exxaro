
INSERT INTO [fact].[ProcessingTran]
           ([ProcessingDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[ProductID]
           ,[ScenarioID]
           ,[UnitOfMeasureID]
           ,[Amount]
           ,[Quantity]
           ,[BusinessKey]
           ,[LoadDate])
select      [Date] [ProcessingDate]
           ,[Co].[CompanyID]
           ,BU.[BusinessUnitID]
           ,[KPIID] [ProductID]
           ,Sc.[ScenarioID]
           ,[UnitOfMeasureID]
           ,[Amount]
           ,0 [Quantity]
           ,[BusinessKey]
           ,getdate() [LoadDate]
from staging.Processing (nolock) P
left outer join [dim].[BusinessUnit] (nolock) BU
   on P.BusinessUnit = Bu.BusinessUnitName
left outer join [dim].[Company] (nolock) Co
   on BU.CompanyCode = Co.CompanyCode
left outer join [dim].[ProductionKPI] (nolock) K
   on P.KPI = K.KPI
left outer join [dim].[Scenario] (nolock) Sc
   on P.Scenario = Sc.Scenario
left outer join [dim].[UnitOfMeasure] (nolock) u
   on P.Unit = U.UnitOfMeasure