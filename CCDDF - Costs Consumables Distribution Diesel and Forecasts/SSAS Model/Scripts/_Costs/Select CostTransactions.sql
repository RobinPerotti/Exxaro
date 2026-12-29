SELECT D.DocumentID
      ,S.ScenarioID
      ,U.UnitID
      ,T.DocumentDate
      ,CY.CurrencyID
      ,CC.CostCentreID
      ,CE.CostElementID
  FROM [staging].[CostTransactionDetail] T
  inner join dim.Document D
  on T.DocumentNumber = D.DocumentNumber
  and T.Narration = D.Narration
  and T.DocumentDate = D.DocumentDate
  and T.ObjectNumber = D.ObjectNumber
  inner join dim.Scenario S
  on T.Scenario = S.Scenario
  inner join [dim].[UnitOfMeasure] U
  on isnull(T.[UnitOfMeasure],'NA') = U.[UnitOfMeasureCode]
  inner join [dim].[Currency] CY
  on isnull(T.Currency,'UNA') = CY.CurrencyCode
  inner join [dim].[CostCentre] CC
  on T.CostCentre = CC.CostCentre
  inner join [dim].[CostElement] CE
  on T.CostElement = CE.CostElement

  select distinct Currency
  from [staging].[CostTransactionDetail]