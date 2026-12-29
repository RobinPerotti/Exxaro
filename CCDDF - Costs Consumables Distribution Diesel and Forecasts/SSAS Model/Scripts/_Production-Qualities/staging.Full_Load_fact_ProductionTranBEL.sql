insert into [fact].[ProductionTranBEL](
            [Date],				
            [SourceInsertDate],	
            [ScenarioID],		
            [ProductID],			
            [CategoryID],		
            [UnitOfMeasureID],	
            [Amount],			
            [ReconAmount],		
            [Quantity],			
            [LoadDate])			
SELECT      [Date]
            ,[SourceInsertDate]
            ,Sc.[ScenarioID]
            ,P2.ProductID 
            ,C.[CategoryID]
            ,isnull(U.UnitOfMeasureID,Uc.UnitOfMeasureID) UnitOfMeasureID
            ,[Value]
            ,[ReconValue]
            ,0 Qty
            ,getdate() [LoadDate]
  FROM [RDM_Finance].[staging].[ProductionBelfast] P
left outer join [dim].[UnitOfMeasure] U
    on      P.[Unit] = U.UnitOfMeasure
left outer join [dim].[UnitOfMeasure] Uc
    on      P.[Unit] = Uc.UnitOfMeasureCode
left outer join [dim].[Product] P2
    on      P.[KPI] = P2.ProductName
left outer join [dim].[Scenario] Sc
    on      P.[Scenario] = Sc.Scenario
left outer join [dim].[Category] C
    on      P.[Category] = C.[CategoryName]

