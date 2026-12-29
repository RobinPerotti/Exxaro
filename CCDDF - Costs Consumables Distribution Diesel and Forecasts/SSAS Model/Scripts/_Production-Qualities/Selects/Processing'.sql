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

SELECT [Date],
         B.BusinessUnitID as CoID,
         B.BusinessUnitID,
      K.[KPIID],
     S.[ScenarioID],
     U.UnitOfMeasureID,
     [Amount],
     0 Qty,
     P.[BusinessKey],
     getdate()
--select count(*)
  FROM [staging].[Processing] P
left outer join dim.BusinessUnit B
on P.BusinessUnit = B.BusinessUnitName

left outer join dim.ProductionKPI K
on p.KPI = K.KPI

  left outer join dim.Scenario S
  on P.Scenario = S.Scenario
left outer join dim.unitofmeasure U
on P.Unit = U.unitofmeasurecode
where [Date] <= '2026-07-31'

--3755
