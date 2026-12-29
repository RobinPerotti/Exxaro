INSERT INTO [fact].[ProductionTranBEL]
           ([CompanyID]
           ,[BusinessUnitID]
           ,[TranDate]
           ,[ScenarioID]
           ,[UnitOfMeasureID]
           ,[KPIID]
           ,[CategoryID]
           ,[ReconValue]
           ,[Amount]
           ,[Quantity]
           ,[SourceInsertDate]
           ,[LoadDate])
SELECT      1                      [CompanyID],           
            1                      [BusinessUnitID],      
            B.[Date]                 [TranDate],          
            S.ScenarioID           [ScenarioID],          
            U.Unitofmeasureid      [UnitOfMeasureID],     
            K.KPIID                [KPIID] ,              
            Ca.CategoryID          [CategoryID] ,         
            [ReconValue]          [ReconValue],          
            Value                   [Amount],             
            0                       [Quantity],           
            [SourceInsertDate]      [SourceInsertDate],   
            getdate()             [LoadDate]              
--select count(*)
  FROM [staging].[ProductionBelfast] B
  left outer join dim.Scenario S
  on B.Scenario = S.Scenario
left outer join dim.unitofmeasure U
on B.Unit = U.unitofmeasurecode
left outer join dim.ProductionKPI K
on B.KPI = K.KPI
left outer join dim.category Ca
on B.Category = Ca.CategoryName
where [Date] <= '2026-07-31'

--57523
--55352
-- 2171
--57523
select * from dim.unitofmeasure