INSERT INTO [fact].[ProductionTranGG]
           ([MeasureID]
           ,[PeriodStart]
           ,[Amount]
           ,[DisplayNameIDL1]
           ,[ScenarioID]
           ,[IntervalType]
           ,[DisplayNameIDL3]
           ,[KPIID]
           ,[KPIL1ID]
           ,[KPIL2ID]
           ,[KPIL3ID]
           ,[KPIL4ID]
           ,[KPIL5ID]
           ,[LastUpdate]
           ,[LocationID]
           ,[LOC_L1ID]
           ,[LOC_L2ID]
           ,[LOC_L3ID]
           ,[LOC_L4ID]
           ,[LOC_L5ID]
           ,[LimitLowLow]
           ,[LimitLow]
           ,[LimitHigh]
           ,[LimitHighHigh]
           ,[SourceLoadDateTime], companyid,businessunitid)
SELECT              S.MeasureID, 
                    S.PeriodStart, 
                    S.Value, 
                    DN.[DisplayNameID] [DisplayNameIDL1],
                    Sc.ScenarioID, 
                    S.IntervalType, 
                    DN3.[DisplayNameID] [DisplayNameIDL3],
                    K.[KPIID], 
                    K1.[KPIL1ID], 
                    K2.[KPIL2ID], 
                    K3.[KPIL3ID], 
                    K4.[KPIL4ID], 
                    K5.[KPIL5ID], 
                    S.LastUpdate, 
                    L.[LocationID],
                    L1.[LOC_L1ID], 
                    L2.[LOC_L2ID], 
                    L3.[LOC_L3ID], 
                    L4.[LOC_L4ID], 
                    L5.[LOC_L5ID], 
                    isnull(S.LimitLowLow,0), 
                    isnull(S.LimitLow,0), 
                    isnull(S.LimitHigh,0), 
                    isnull(S.LimitHighHigh,0), 
                    S.LoadDateTime,2,2
--select count(*)
FROM                staging.GGProduction S
left outer join     [dim].[DisplayName] DN
    on              S.DisplayName_L1 = DN.[DisplayName]
left outer join     [dim].[Scenario] Sc
    on              S.[Version] = Sc.Scenario
left outer join     [dim].[DisplayName] DN3
    on              S.DisplayName_L3 = DN3.[DisplayName]
left outer join     [dim].[ProductionKPI] K
    on              S.KPI = K.[KPI]
left outer join     [dim].[ProductionKPI_L1] K1
    on              S.KPI_L1 = K1.[KPI_L1]
left outer join     [dim].[ProductionKPI_L2] K2
    on              S.KPI_L2 = K2.[KPI_L2]
left outer join     [dim].[ProductionKPI_L3] K3
    on              S.KPI_L3 = K3.[KPI_L3]
left outer join     [dim].[ProductionKPI_L4] K4
    on              S.KPI_L4 = K4.[KPI_L4]
left outer join     [dim].[ProductionKPI_L5] K5
    on              S.KPI_L5 = K5.[KPI_L5]
left outer join     [dim].[Location] L
    on              S.[Location] = L.[Location]
left outer join     [dim].[LOC_L1] L1
    on              S.LOC_L1 = L1.[LOC_L1]
left outer join     [dim].[LOC_L2] L2
    on              S.LOC_L2 = L2.[LOC_L2]
left outer join     [dim].[LOC_L3] L3
    on              S.LOC_L3 = L3.[LOC_L3]
left outer join     [dim].[LOC_L4] L4
    on              S.LOC_L4 = L4.[LOC_L4]
left outer join     [dim].[LOC_L5] L5
    on              S.LOC_L5 = L5.[LOC_L5]
WHERE       (PeriodStart <= '2026-07-31')




INSERT INTO [pending].[ProductionTranGG]
           ([MeasureID]
           ,[PeriodStart]
           ,[Amount]
           ,[DisplayNameIDL1]
           ,[ScenarioID]
           ,[IntervalType]
           ,[DisplayNameIDL3]
           ,[KPIID]
           ,[KPIL1ID]
           ,[KPIL2ID]
           ,[KPIL3ID]
           ,[KPIL4ID]
           ,[KPIL5ID]
           ,[LastUpdate]
           ,[LocationID]
           ,[LOC_L1ID]
           ,[LOC_L2ID]
           ,[LOC_L3ID]
           ,[LOC_L4ID]
           ,[LOC_L5ID]
           ,[LimitLowLow]
           ,[LimitLow]
           ,[LimitHigh]
           ,[LimitHighHigh]
           ,[SourceLoadDateTime], companyid,businessunitid)
SELECT              S.MeasureID, 
                    S.PeriodStart, 
                    S.Value, 
                    DN.[DisplayNameID] [DisplayNameIDL1],
                    Sc.ScenarioID, 
                    S.IntervalType, 
                    DN3.[DisplayNameID] [DisplayNameIDL3],
                    K.[KPIID], 
                    K1.[KPIL1ID], 
                    K2.[KPIL2ID], 
                    K3.[KPIL3ID], 
                    K4.[KPIL4ID], 
                    K5.[KPIL5ID], 
                    S.LastUpdate, 
                    L.[LocationID],
                    L1.[LOC_L1ID], 
                    L2.[LOC_L2ID], 
                    L3.[LOC_L3ID], 
                    L4.[LOC_L4ID], 
                    L5.[LOC_L5ID], 
                    isnull(S.LimitLowLow,0), 
                    isnull(S.LimitLow,0), 
                    isnull(S.LimitHigh,0), 
                    isnull(S.LimitHighHigh,0), 
                    S.LoadDateTime,2,2

FROM                staging.GGProduction S
left outer join     [dim].[DisplayName] DN
    on              S.DisplayName_L1 = DN.[DisplayName]
left outer join     [dim].[Scenario] Sc
    on              S.[Version] = Sc.Scenario
left outer join     [dim].[DisplayName] DN3
    on              S.DisplayName_L3 = DN3.[DisplayName]
left outer join     [dim].[ProductionKPI] K
    on              S.KPI = K.[KPI]
left outer join     [dim].[ProductionKPI_L1] K1
    on              S.KPI_L1 = K1.[KPI_L1]
left outer join     [dim].[ProductionKPI_L2] K2
    on              S.KPI_L2 = K2.[KPI_L2]
left outer join     [dim].[ProductionKPI_L3] K3
    on              S.KPI_L3 = K3.[KPI_L3]
left outer join     [dim].[ProductionKPI_L4] K4
    on              S.KPI_L4 = K4.[KPI_L4]
left outer join     [dim].[ProductionKPI_L5] K5
    on              S.KPI_L5 = K5.[KPI_L5]
left outer join     [dim].[Location] L
    on              S.[Location] = L.[Location]
left outer join     [dim].[LOC_L1] L1
    on              S.LOC_L1 = L1.[LOC_L1]
left outer join     [dim].[LOC_L2] L2
    on              S.LOC_L2 = L2.[LOC_L2]
left outer join     [dim].[LOC_L3] L3
    on              S.LOC_L3 = L3.[LOC_L3]
left outer join     [dim].[LOC_L4] L4
    on              S.LOC_L4 = L4.[LOC_L4]
left outer join     [dim].[LOC_L5] L5
    on              S.LOC_L5 = L5.[LOC_L5]
WHERE       (PeriodStart > '2026-07-31')



truncate table staging.GGProduction
truncate table [pending].[ProductionTranGG]
truncate table [fact].[ProductionTranGG]


select distinct DisplayName_L3 from staging.GGProduction
select count(*)
from staging.GGProduction
    

select sum(C1)
from (
select count(*) C1
from [fact].[ProductionTranGG]
union all select count(*) C1
from [pending].[ProductionTranGG] )P