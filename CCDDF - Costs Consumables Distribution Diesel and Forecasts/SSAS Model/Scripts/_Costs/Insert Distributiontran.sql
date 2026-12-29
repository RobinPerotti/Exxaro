INSERT INTO [fact].[DistributionTran]
           ([Name]
           ,[DocumentNumber]
           ,[DocumentDate]
           ,[PostingDate]
           ,[ObjectNumber]
           ,[ControllingArea]
           ,[CurrencyID]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[DepartmentID]
           ,[CostCentreID]
           ,[CostElementID]
           ,[CC_CE_ID]
           ,[ScenarioID]
			  ,[Year]
			  ,[Month]
           ,[Amount]
           ,[MartLoadDate]
           ,[MartUpdateDate]
           ,[LoadDate])
select case when [DD].[Name] = '' then [DD].[CostElementName] else [DD].[Name] end [Name],
			[DD].[DocumentNumber],
			[DD].[DocumentDate],
			[DD].[PostingDate],
			[DD].[ObjectNumber],
			[DD].[ControllingArea],
			[Cu].[CurrencyID],
			[Co].[CompanyID],
			[Bu].[BusinessUnitID],
			[DP].[DepartmentID],
			[CC].[CostCentreID],
			[CE].[CostElementID],
			[CCE].[CC_CE_ID],
			[Sc].[ScenarioID],
			[DD].[Year],
			[DD].[Month],
			[DD].[Amount],
			[DD].[MartLoadDate],
			[DD].[MartUpdateDate],
			getdate()
from [staging].[DistributionRawData] (nolock) DD
left outer join dim.Currency (nolock) Cu on DD.[Currency] = Cu.CurrencyCode
left outer join dim.Company (nolock) Co on DD.CompanyCode = Co.CompanyCode
left outer join dim.BusinessUnit (nolock) Bu on Co.BusinessUnit = Bu.BusinessUnit
left outer join dim.Department (nolock) DP on DD.[Department] = DP.[DepartmentName]
left outer join dim.CostCentre (nolock) CC on DD.[CostCentre] = CC.CostCentre
left outer join dim.CostElement (nolock) CE on DD.[CostElement] = CE.CostElement
left outer join dim.CostCentreElement (nolock) CCE ON CC.CostCentreID = CCE.CostCentreID and CE.CostElementID = CCE.CostElementID
left outer join dim.Scenario (nolock) Sc on DD.Scenario = Sc.Scenario