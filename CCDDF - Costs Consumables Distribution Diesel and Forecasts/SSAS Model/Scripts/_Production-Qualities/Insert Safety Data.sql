insert into [fact].[SafetyTran] (
                   [TranDate]
                   ,[Period_Start]
                   ,[Period_End]
                   ,[BusinessUnitID]
                   ,[TITrendID]
                   ,[LTIFRTrendID]
                   ,[Fatals]
                   ,[LTIs]
                   ,[MTC]
                   ,[FAC]
                   ,[LTIFR]
                   ,[TI_Total]
                   ,[HPIs]
                   ,[TRI]
                   ,[TRIFR]
                   ,[SourceLoadDateTime]
                   ,[LoadDate])
SELECT             [Period_Start] [TranDate]
                   ,[Period_Start]
                   ,[Period_End]
                   ,B.[BusinessUnitID]
                   ,TI.[TrendID] [TITrendID]
                   ,LI.[TrendID] [LTIFRTrendID]
                   ,[Fatals]
                   ,[LTIs]
                   ,[MTC]
                   ,[FAC]
                   ,[LTIFR]
                   ,[TI_Total]
                   ,[HPIs]
                   ,[TRI]
                   ,[TRIFR]
                   ,[LoadDateTime] [SourceLoadDateTime]
                   ,getdate() [LoadDate]
from               [staging].[ExxaroSafetyData] (nolock) S
left outer join   (select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit') DM
   on             S.BU = DM.BusinessUnitText
left outer join   [dim].[BusinessUnit] (nolock) B
   on             DM.GlobalText = B.BusinessUnitName
left outer join   [dim].[Trend] (nolock) TI
   on             S.[TI_Trend] = TI.Trend
left outer join   [dim].[Trend] (nolock) LI
   on             S.[LTIFR_Trend] = LI.Trend
where             [Period_Start] <= '2026-08-31'



insert into [pending].[SafetyTran] (
                   [TranDate]
                   ,[Period_Start]
                   ,[Period_End]
                   ,[BusinessUnitID]
                   ,[TITrendID]
                   ,[LTIFRTrendID]
                   ,[Fatals]
                   ,[LTIs]
                   ,[MTC]
                   ,[FAC]
                   ,[LTIFR]
                   ,[TI_Total]
                   ,[HPIs]
                   ,[TRI]
                   ,[TRIFR]
                   ,[SourceLoadDateTime]
                   ,[LoadDate])
SELECT             [Period_Start] [TranDate]
                   ,[Period_Start]
                   ,[Period_End]
                   ,B.[BusinessUnitID]
                   ,TI.[TrendID] [TITrendID]
                   ,LI.[TrendID] [LTIFRTrendID]
                   ,[Fatals]
                   ,[LTIs]
                   ,[MTC]
                   ,[FAC]
                   ,[LTIFR]
                   ,[TI_Total]
                   ,[HPIs]
                   ,[TRI]
                   ,[TRIFR]
                   ,[LoadDateTime] [SourceLoadDateTime]
                   ,getdate() [LoadDate]
from               [staging].[ExxaroSafetyData] (nolock) S
left outer join   (select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit') DM
   on             S.BU = DM.BusinessUnitText
left outer join   [dim].[BusinessUnit] (nolock) B
   on             DM.GlobalText = B.BusinessUnitName
left outer join   [dim].[Trend] (nolock) TI
   on             S.[TI_Trend] = TI.Trend
left outer join   [dim].[Trend] (nolock) LI
   on             S.[LTIFR_Trend] = LI.Trend
where             [Period_Start] > '2026-08-31'