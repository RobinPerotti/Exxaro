insert into [pending].[ProductionTranLPN] 
                ([CapturedDate]
                ,[TranDate]
                ,[PeriodStart]
                ,[PeriodEnd]
                ,[PeriodID]
                ,[ScenarioID]
                ,[UnitOfMeasureID]
                ,[ThemeID]
                ,[RegionID]
                ,[BusinessUnitID]
                ,[CompanyID]
                ,[Amount]
                ,[KPIID]
                ,[KPIL1ID]
                ,[KPIL2ID]
                ,[LoadDateTime])
select           S.[CapturedDate], S.[CapturedDate]
               ,S.[PeriodStart]
               ,S.[PeriodEnd]
               ,P.PeriodID
               ,Sc.ScenarioID
               ,U.UnitOfMeasureID
               ,T.ThemeID
               ,R.RegionID
               ,B.BusinessUnitID
               ,Co.CompanyID
               ,S.[Value] [Amount]
               ,K.KPIID
               ,K1.KPIL1ID
               ,K2.KPIL2ID
               ,[LoadDateTime]
--select count(*)
FROM            [staging].[LPNProduction] S
left outer join [dim].[Periods] P
    on          S.[Period] = P.PeriodCode
left outer join [dim].[Scenario] Sc
    on          S.Scenario = Sc.Scenario
left outer join [dim].[UnitOfMeasure] U
    on          S.[Unit] = U.UnitOfMeasure
left outer join [dim].[Themes] T
    on          S.[Theme] = T.[ThemeDescription]
left outer join [dim].[Regions] R
    on          S.Region = R.[RegionDescription]
left outer join [dim].[BusinessUnit] B
    on          S.BU = B.BusinessUnitName
left outer join [dim].[Company] Co
    on          B.CompanyCode = Co.CompanyCode
left outer join [dim].[ProductionKPI] K
    on          S.KPI = K.KPI
left outer join [dim].[ProductionKPI_L1] K1
    on          S.Sub_KPI = K1.KPI_L1
left outer join [dim].[ProductionKPI_L2] K2
    on          S.Sub_KPI2 = K2.KPI_L2
where   S.[CapturedDate] > '2026-07-31'

insert into [fact].[ProductionTranLPN] 
                ([CapturedDate]
                ,[TranDate]
                ,[PeriodStart]
                ,[PeriodEnd]
                ,[PeriodID]
                ,[ScenarioID]
                ,[UnitOfMeasureID]
                ,[ThemeID]
                ,[RegionID]
                ,[BusinessUnitID]
                ,[CompanyID]
                ,[Amount]
                ,[KPIID]
                ,[KPIL1ID]
                ,[KPIL2ID]
                ,[LoadDateTime])
select           S.[CapturedDate], S.[CapturedDate]
                ,S.[PeriodStart]
                ,S.[PeriodEnd]
                ,P.PeriodID
                ,Sc.ScenarioID
                ,U.UnitOfMeasureID
                ,T.ThemeID
                ,R.RegionID
                ,B.BusinessUnitID
                ,Co.CompanyID
                ,S.[Value] [Amount]
                ,K.KPIID
                ,K1.KPIL1ID
                ,K2.KPIL2ID
                ,[LoadDateTime]
FROM            [staging].[LPNProduction] S
left outer join [dim].[Periods] P
    on          S.[Period] = P.PeriodCode
left outer join [dim].[Scenario] Sc
    on          S.Scenario = Sc.Scenario
left outer join [dim].[UnitOfMeasure] U
    on          S.[Unit] = U.UnitOfMeasure
left outer join [dim].[Themes] T
    on          S.[Theme] = T.[ThemeDescription]
left outer join [dim].[Regions] R
    on          S.Region = R.[RegionDescription]
left outer join [dim].[BusinessUnit] B
    on          S.BU = B.BusinessUnitName
left outer join [dim].[Company] Co
    on          B.CompanyCode = Co.CompanyCode
left outer join [dim].[ProductionKPI] K
    on          S.KPI = K.KPI
left outer join [dim].[ProductionKPI_L1] K1
    on          S.Sub_KPI = K1.KPI_L1
left outer join [dim].[ProductionKPI_L2] K2
    on          S.Sub_KPI2 = K2.KPI_L2
where   S.[CapturedDate] <= '2026-07-31'


truncate table [fact].[ProductionTranLPN] 
truncate table [pending].[ProductionTranLPN] 
truncate table [staging].[LPNProduction]

select count(*)
from [staging].[LPNProduction]
    

select sum(C1)
from (
select count(*) C1
from [pending].[ProductionTranLPN]
union all select count(*) C1
from[fact].[ProductionTranLPN]) P