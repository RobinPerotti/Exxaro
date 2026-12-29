INSERT INTO [fact].[ConsumablesTran]
           ([Name]
           ,[DocumentNumber]
           ,[CurrencyID]
           ,[UnitOfMeasureID]
           ,[PostedUnitOfMeasureID]
           ,[ControllingArea]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[DepartmentID]
           ,[CostCentreID]
           ,[CostElementID]
           ,[CC_CE_ID]
           ,[ScenarioID]
           ,[ConsumableItemID]
           ,[MaterialNumber]
           ,[PurchasingDocumentNumber]
           ,[Year]
           ,[Month]
           ,[DocumentDate]
           ,[PostingDate]
           ,[Amount]
           ,[TotalQuantity]
           ,[MartLoadDate]
           ,[MartUpdateDate]
           ,[LoadDate])
select case when [CD].[Name] = '' then [ConsumableName] else [CD].[Name] end [Name],
			[DocumentNumber],
			Cu.CurrencyID,
			U.UnitOfMeasureID,
			PU.UnitOfMeasureID PostedUnitOfMeasureID,
			ControllingArea,
			Co.CompanyID,
			Bu.BusinessUnitID,
			DP.DepartmentID,
			CC.CostCentreID,
			CE.CostElementID,
			CCE.CC_CE_ID,
         Sc.ScenarioID,
			CI.[ConsumableItemID],
			CD.[MaterialNumber],
			CD.[PurchasingDocumentNumber],
			CD.[Year],
			CD.[Month],
			CD.[DocumentDate],
			CD.[PostingDate],
			CD.[Amount],
			CD.[TotalQuantity],
			CD.[MartLoadDate],
			CD.[MartUpdateDate],
			getdate()
from [staging].[ConsumablesRawData] (nolock) CD
left outer join dim.Currency (nolock) Cu on CD.[Currency] = Cu.CurrencyCode
left outer join dim.UnitOfMeasure (nolock) U on CD.[UnitOfMeasure] = U.[UnitOfMeasureCode]
left outer join dim.UnitOfMeasure (nolock) PU on CD.[PostedUnitOfMeasure] = PU.[UnitOfMeasureCode]
left outer join dim.ConsumableItem (nolock) CI on CD.[ConsumablesID] = CI.[ConsumableItemID]
left outer join dim.Department (nolock) DP on CD.[Department] = DP.[DepartmentName]
left outer join dim.CostCentre (nolock) CC on CD.[CostCentre] = CC.CostCentre
left outer join dim.CostElement (nolock) CE on CD.[CostElement] = CE.CostElement
left outer join dim.CostCentreElement (nolock) CCE ON CC.CostCentreID = CCE.CostCentreID and CE.CostElementID = CCE.CostElementID
left outer join dim.Company (nolock) Co on CD.CompanyCode = Co.CompanyCode
left outer join dim.BusinessUnit (nolock) Bu on Co.BusinessUnit = Bu.BusinessUnit
left outer join dim.Scenario (nolock) Sc on CD.Scenario = Sc.Scenario