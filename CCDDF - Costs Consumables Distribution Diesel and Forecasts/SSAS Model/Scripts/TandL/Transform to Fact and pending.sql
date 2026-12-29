INSERT INTO [fact].[ProcessingTran]
           ([ProcessingDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[ProductID]
           ,[ScenarioID]
         s  ,[UnitOfMeasureID]
           ,[Amount]
           ,[Quantity]
           ,[BusinessKey]
           ,[LoadDate])
select      [Date] [ProcessingDate]
           ,[Co].[CompanyID]
           ,BU.[BusinessUnitID]
           ,[KPIID] [ProductID]
           ,Sc.[Scenario]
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


insert into [pending].[MiningTran] (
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
where MiningDate <= '2026-07-31'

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



insert into          [pending].[ProductionTranMAT]
                    ([ProductionDate]
                    ,[BusinessUnitID]
                    ,[CompanyID]
                    ,[MineID]
                    ,[Tonnes]
                    ,[Budget]
                    ,[Forecast]
                    ,[LoadDate])
select              S.ProductionDate
                    ,4
                    ,4
                    ,M.MineID
                    ,S.Tonnes
                    ,S.Budget
                    ,S.Forecast
                    ,S.LoadDate
 
from                staging.MatlaProduction S
left outer join     [dim].[Mine] M
on                  S.Mine = M.Mine
where S.ProductionDate > '2026-07-31'


insert into          [fact].[ProductionTranMAT]
                    ([ProductionDate]
                    ,[BusinessUnitID]
                    ,[CompanyID]
                    ,[MineID]
                    ,[Tonnes]
                    ,[Budget]
                    ,[Forecast]
                    ,[LoadDate])
select              S.ProductionDate
                    ,4
                    ,4
                    ,M.MineID
                    ,S.Tonnes
                    ,S.Budget
                    ,S.Forecast
                    ,S.LoadDate
 
from                staging.MatlaProduction S
left outer join     [dim].[Mine] M
on                  S.Mine = M.Mine
where S.ProductionDate <= '2026-07-31'

insert into [fact].[ProductionTranBEL](
				[CompanyID],
				[BusinessUnitID],
				ScenarioID,
				ReconValue,
				[UnitOfMeasureID],
				KPIID,
				LoadDate,
				TranDate,
				SourceInsertDate,
				CategoryID,
				[Amount])
SELECT		1 [CompanyID],
				1 [BusinessUnitID],
S.ScenarioID, 
				B.ReconValue, 
				U.[UnitOfMeasureID], 
				K.KPIID,
				B.LoadDateTime,
				B.[Date], 
				B.SourceInsertDate, 
				C.CategoryID, 
				B.[Value]
FROM			staging.ProductionBelfast B
left outer join	[dim].[Scenario] S
	on			B.Scenario = S.Scenario
left outer join	[dim].[UnitOfMeasure] U
	on			B.Unit = U.UnitOfMeasureCode
left outer join [dim].[ProductionKPI] K
	on			B.KPI = K.KPI
left outer join [dim].[Category] C
	on			B.Category = C.[CategoryName]
where B.[Date] <= '2026-07-31'

insert into [pending].[ProductionTranBEL](
				[CompanyID],
				[BusinessUnitID],
				ScenarioID,
				ReconValue,
				[UnitOfMeasureID],
				KPIID,
				LoadDate,
				TranDate,
				SourceInsertDate,
				CategoryID,
				[Amount])
SELECT		1 [CompanyID],
				1 [BusinessUnitID],
S.ScenarioID, 
				B.ReconValue, 
				U.[UnitOfMeasureID], 
				K.KPIID,
				B.LoadDateTime,
				B.[Date], 
				B.SourceInsertDate, 
				C.CategoryID, 
				B.[Value]
FROM			staging.ProductionBelfast B
left outer join	[dim].[Scenario] S
	on			B.Scenario = S.Scenario
left outer join	[dim].[UnitOfMeasure] U
	on			B.Unit = U.UnitOfMeasureCode
left outer join [dim].[ProductionKPI] K
	on			B.KPI = K.KPI
left outer join [dim].[Category] C
	on			B.Category = C.[CategoryName]
where B.[Date] > '2026-07-31'

INSERT INTO     [fact].[ProductionTranMAF]
               ([ReportDate]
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
where [ReportDate] <= '2026-07-31'



INSERT INTO     [pending].[ProductionTranMAF]
               ([ReportDate]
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
where [ReportDate] > '2026-07-31'



insert into [pending].[ProductionTranLPN] 
                ([CapturedDate]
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
select           S.[CapturedDate]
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
select           S.[CapturedDate]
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





insert into [fact].[QualitiesTran]
           ([RBCTDestinationDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[CategoryID]
           ,[TrainNo]
           ,[Ash]
           ,[Sulphur]
           ,[TotalMoisture]
           ,[CV]
           ,[LoadDateTime])
select [RBCTDestinationDate]
           ,Co.[CompanyID]
           ,BU.[BusinessUnitID]
           ,Ca.[CategoryID]
           ,[TrainNo]
           ,[Ash]
           ,[Sulphur]
           ,[TotalMoisture]
           ,[CV]
           ,[LoadDateTime]
from        [staging].[Qualities] Q
left outer join (select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit') DM
   on       Q.BU = DM.BusinessUnitText
left outer join [dim].[BusinessUnit] (nolock) BU
   on       DM.GlobalText = [BU].[BusinessUnitName]
left outer join [dim].[Company] (nolock) Co
   on       [BU].CompanyCode = [Co].[CompanyCode]
left outer join [dim].[Category] (nolock) Ca
   on       Q.Category = Ca.CategoryName
where [RBCTDestinationDate] <= '2026-07-31'

insert into [pending].[QualitiesTran]
           ([RBCTDestinationDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[CategoryID]
           ,[TrainNo]
           ,[Ash]
           ,[Sulphur]
           ,[TotalMoisture]
           ,[CV]
           ,[LoadDateTime])
select [RBCTDestinationDate]
           ,Co.[CompanyID]
           ,BU.[BusinessUnitID]
           ,Ca.[CategoryID]
           ,[TrainNo]
           ,[Ash]
           ,[Sulphur]
           ,[TotalMoisture]
           ,[CV]
           ,[LoadDateTime]
from        [staging].[Qualities] Q
left outer join (select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit') DM
   on       Q.BU = DM.BusinessUnitText
left outer join [dim].[BusinessUnit] (nolock) BU
   on       DM.GlobalText = [BU].[BusinessUnitName]
left outer join [dim].[Company] (nolock) Co
   on       [BU].CompanyCode = [Co].[CompanyCode]
left outer join [dim].[Category] (nolock) Ca
   on       Q.Category = Ca.CategoryName
where [RBCTDestinationDate] > '2026-07-31'


INSERT INTO [pending].[QualitiesTranMAT]
           ([QualityDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[ActualTons_AsReceived]
           ,[TotalMoisture]
           ,[InherentMoisture]
           ,[GCV_Daily]
           ,[GCV_7DMA]
           ,[Ash_Daily]
           ,[Ash_7DMA]
           ,[TotalSulphur]
           ,[SulphurIntensity_Daily]
           ,[SulphurIntensity_7DMA]
           ,[AI_Daily]
           ,[AI_7DMA]
           ,[VolatileMatter_Daily]
           ,[VolatileMatter_7DMA]
           ,[AshFusionTemp_Daily]
           ,[AshFusionTemp_7DMA]
           ,[Size_0_60mm_Daily]
           ,[Size_0_60mm_7DMA]
           ,[Size_5_50mm_Daily]
           ,[Size_5_50mm_7DMA]
           ,[Size_30_3_35mm_Daily]
           ,[Size_30_3_35mm_7DMA]
           ,[Size_15_1mm_Daily]
           ,[Size_15_1mm_7DMA]
           ,[ActualTons_CorrectedForMoisture]
           ,[SourceFile]
           ,[SourceSheet]
           ,[LoadDate])
select      [QualityDate]
           ,4 [CompanyID]
           ,4 [BusinessUnitID]
           ,[ActualTons_AsReceived]
           ,[TotalMoisture]
           ,[InherentMoisture]
           ,[GCV_Daily]
           ,[GCV_7DMA]
           ,[Ash_Daily]
           ,[Ash_7DMA]
           ,[TotalSulphur]
           ,[SulphurIntensity_Daily]
           ,[SulphurIntensity_7DMA]
           ,[AI_Daily]
           ,[AI_7DMA]
           ,[VolatileMatter_Daily]
           ,[VolatileMatter_7DMA]
           ,[AshFusionTemp_Daily]
           ,[AshFusionTemp_7DMA]
           ,[Size_0_60mm_Daily]
           ,[Size_0_60mm_7DMA]
           ,[Size_5_50mm_Daily]
           ,[Size_5_50mm_7DMA]
           ,[Size_30_3_35mm_Daily]
           ,[Size_30_3_35mm_7DMA]
           ,[Size_15_1mm_Daily]
           ,[Size_15_1mm_7DMA]
           ,[ActualTons_CorrectedForMoisture]
           ,[SourceFile]
           ,[SourceSheet]
           ,[LoadDate]
from      [staging].[MatlaQualities]
where QualityDate > '2026-07-31'



INSERT INTO [fact].[QualitiesTranMAT]
           ([QualityDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[ActualTons_AsReceived]
           ,[TotalMoisture]
           ,[InherentMoisture]
           ,[GCV_Daily]
           ,[GCV_7DMA]
           ,[Ash_Daily]
           ,[Ash_7DMA]
           ,[TotalSulphur]
           ,[SulphurIntensity_Daily]
           ,[SulphurIntensity_7DMA]
           ,[AI_Daily]
           ,[AI_7DMA]
           ,[VolatileMatter_Daily]
           ,[VolatileMatter_7DMA]
           ,[AshFusionTemp_Daily]
           ,[AshFusionTemp_7DMA]
           ,[Size_0_60mm_Daily]
           ,[Size_0_60mm_7DMA]
           ,[Size_5_50mm_Daily]
           ,[Size_5_50mm_7DMA]
           ,[Size_30_3_35mm_Daily]
           ,[Size_30_3_35mm_7DMA]
           ,[Size_15_1mm_Daily]
           ,[Size_15_1mm_7DMA]
           ,[ActualTons_CorrectedForMoisture]
           ,[SourceFile]
           ,[SourceSheet]
           ,[LoadDate])
select      [QualityDate]
           ,4 [CompanyID]
           ,4 [BusinessUnitID]
           ,[ActualTons_AsReceived]
           ,[TotalMoisture]
           ,[InherentMoisture]
           ,[GCV_Daily]
           ,[GCV_7DMA]
           ,[Ash_Daily]
           ,[Ash_7DMA]
           ,[TotalSulphur]
           ,[SulphurIntensity_Daily]
           ,[SulphurIntensity_7DMA]
           ,[AI_Daily]
           ,[AI_7DMA]
           ,[VolatileMatter_Daily]
           ,[VolatileMatter_7DMA]
           ,[AshFusionTemp_Daily]
           ,[AshFusionTemp_7DMA]
           ,[Size_0_60mm_Daily]
           ,[Size_0_60mm_7DMA]
           ,[Size_5_50mm_Daily]
           ,[Size_5_50mm_7DMA]
           ,[Size_30_3_35mm_Daily]
           ,[Size_30_3_35mm_7DMA]
           ,[Size_15_1mm_Daily]
           ,[Size_15_1mm_7DMA]
           ,[ActualTons_CorrectedForMoisture]
           ,[SourceFile]
           ,[SourceSheet]
           ,[LoadDate]
from      [staging].[MatlaQualities]
where QualityDate <= '2026-07-31'


INSERT INTO [fact].[QualitiesTranDOM]
           ([TranDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[MarketID]
           ,[ProductID]
           ,[QualitiesID]
           ,[CustomerID]
           ,[Amount]
           ,[Quantity]
           ,[SourceLoadDateTime]
           ,[LoadDate])
select      [Date] [TranDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[MarketID]
           ,[ProductID]
           ,[QualitiesID]
           ,[CustomerID]
           ,[Value] [Amount]
           ,0 [Quantity]
           ,[LoadDateTime] [SourceLoadDateTime]
           ,getdate() [LoadDate]
from        [staging].[domestic_qualities] (nolock) DQ
left outer join (select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit') DM
   on       DQ.BU = DM.BusinessUnitText
left outer join [dim].[BusinessUnit] (nolock) BU
   on       DM.GlobalText = [BU].[BusinessUnitName]
left outer join [dim].[Company] (nolock) Co
   on       [BU].CompanyCode = [Co].[CompanyCode]
left outer join [dim].[Market] (nolock) M
   on       DQ.Market = M.MarketName
left outer join [dim].[ProductKPI] (nolock) P
   on       DQ.[Product] = P.ProductDisplay
left outer join [dim].[Qualities] (nolock) Q
   on       DQ.Quality = Q.[QualityDisplay]
left outer join [dim].[Customer] (nolock) Cu
   on       DQ.CustomerName = Cu.CustomerName
where [Date] <= '2026-07-31'

INSERT INTO [pending].[QualitiesTranDOM]
           ([TranDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[MarketID]
           ,[ProductID]
           ,[QualitiesID]
           ,[CustomerID]
           ,[Amount]
           ,[Quantity]
           ,[SourceLoadDateTime]
           ,[LoadDate])
select      [Date] [TranDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[MarketID]
           ,[ProductID]
           ,[QualitiesID]
           ,[CustomerID]
           ,[Value] [Amount]
           ,0 [Quantity]
           ,[LoadDateTime] [SourceLoadDateTime]
           ,getdate() [LoadDate]
from        [staging].[domestic_qualities] (nolock) DQ
left outer join (select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit') DM
   on       DQ.BU = DM.BusinessUnitText
left outer join [dim].[BusinessUnit] (nolock) BU
   on       DM.GlobalText = [BU].[BusinessUnitName]
left outer join [dim].[Company] (nolock) Co
   on       [BU].CompanyCode = [Co].[CompanyCode]
left outer join [dim].[Market] (nolock) M
   on       DQ.Market = M.MarketName
left outer join [dim].[ProductKPI] (nolock) P
   on       DQ.[Product] = P.ProductDisplay
left outer join [dim].[Qualities] (nolock) Q
   on       DQ.Quality = Q.[QualityDisplay]
left outer join [dim].[Customer] (nolock) Cu
   on       DQ.CustomerName = Cu.CustomerName
where [Date] > '2026-07-31'




INSERT INTO [fact].[SalesTranBF]
           ([Filename]
           ,[user_report_year]
           ,[user_report_month]
           ,[timePeriod]
           ,[timePeriodNumeric]
           ,[BusinessUnitID]
           ,[grade]
           ,[total_sales_agg_subtype]
           ,[transport_mode]
           ,[transport_method]
           ,[measure]
           ,[port]
           ,[export_flowagg_type]
           ,[domestic_flow_agg_type]
           ,[submeasure]
           ,[customer_group]
           ,[Market]
           ,[customer]
           ,[customer_plant]
           ,[value]
           ,[Market_cl]
           ,[Market_alias]
           ,[Market_segment_customer]
           ,[CargoMovementType]
           ,[port_cl]
           ,[customer_group_cl]
           ,[customer_plant_cl]
           ,[BusinessUnit]
           ,[MonthStart]
           ,[Date]
           ,[DailyValue]
           ,[LoadDateTime])
select      [Filename]
           ,[user_report_year]
           ,[user_report_month]
           ,[timePeriod]
           ,[timePeriodNumeric]
           ,BU.[BusinessUnitID]
           ,[grade]
           ,[total_sales_agg_subtype]
           ,[transport_mode]
           ,[transport_method]
           ,[measure]
           ,[port]
           ,[export_flowagg_type]
           ,[domestic_flow_agg_type]
           ,[submeasure]
           ,[customer_group]
           ,[Market]
           ,[customer]
           ,[customer_plant]
           ,[value]
           ,[Market_cl]
           ,[Market_alias]
           ,[Market_segment_customer]
           ,[CargoMovementType]
           ,[port_cl]
           ,[customer_group_cl]
           ,[customer_plant_cl]
           ,BU.[BusinessUnitName] BusinessUnit
           ,[MonthStart]
           ,[Date]
           ,[DailyValue]
           ,[LoadDateTime]
from        [staging].[Exxaro_Sales_Budget_Forecast] (nolock) SBF
left outer join   (Select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnitCode')[DM]
   on       SBF.BU = DM.BusinessUnitText
left outer join   [dim].[BusinessUnit] (nolock) [BU]
   on       DM.GlobalText = BU.BusinessUnit


   insert into [pending].[MiningTran] (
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
where MiningDate <= '2026-07-31'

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

