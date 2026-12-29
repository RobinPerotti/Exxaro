SELECT            [TransactionId]                  [SourceTransactionID],
                  [Date]                           [TranDate],
                  [TransactionStartDatetime]       [TrxStartDate],
                  [TransactionEndDatetime]         [TrxEndDate],
                  [GroupStart]                     [GroupStart],
                  [GroupEnd]                       [GroupEnd],
                  year([Date])                     [FinancialYear],
                  year([Date])                     [Year],
                  month([Date])                    [FinancialPeriod],
                  month([Date])                    [Month],
                  (year([Date])*100)+month([Date]) [PeriodRef],
                  [Co].[CompanyID]                 [CompanyID],
                  [Co].[BusinessUnitID]            [BusinessUnitID],
                  [T].[TransactionTypeID]          [TransactionTypeID],
                  [L].[LocationID]                 [LocationID],
                  [CC].[CostCentreID]              [CostCentreID],
                  [CE].[CostElementID]             [CostElementID],
                  [CCE].[CC_CE_ID]                 [CC_CE_ID],
                  [Sc].[ScenarioID]                [ScenarioID],
                  [At].[AssetTypeID]               [AssetTypeID],
                  [Af].[AssetFunctionID]           [AssetFunctionID],
                  [D].[AssetDecription]            [AssetDecription],
                  [D].[AssetTag]                   [AssetTag],
                  [D].[AssetFleetOwner]            [AssetFleetOwner],
                  [D].[FleetOwnerType]             [FleetOwnerType],
                  [D].[BowserCode]                 [BowserCode],
                  [D].[BowserRegistrationNumber]   [BowserRegistrationNumber],
                  [D].[Manufacturer]               [Manufacturer],
                  [D].[Controller]                 [Controller],
                  [D].[Model]                      [Model],
                  [D].[Operator]                   [Operator],
                  [D].[PersonnelType]              [PersonnelType],
                  [D].[RegistrationNumber]         [RegistrationNumber],
                  [D].[UserTag]                    [UserTag],
                  [D].[TransactionCount]           [TransactionCount],
                  [U].[UnitOfMeasureID]            [UnitOfMeasureID],
                  [D].[StartOdometer]              [StartOdometer],
                  [D].[EndOdometer]                [EndOdometer],
                  [D].[KilometersTravelled]        [KilometersTravelled],
                  [D].[HoursOperated]              [HoursOperated],
                  [D].[ReceiptVolume]              [ReceiptVolume],
                  [D].[DispenseVolume]             [DispenseVolume],
                  [D].[FillingVolume]              [FillingVolume],      
                  [D].[Litres]                     [Litres],      
                  [D].[DieselBurnRate(L/hr)]       [DieselBurnRatePerKm], 
                  [D].[FuelEfficiency(hr/L)]       [FuelEfficiencyPerKm],  
                  [D].[DieselPrice(R)]             [DieselPrice],      
                  [D].[Total(R)]                   [DieselTotal],      
                  getdate()                        [LoadDateTime]
from              [staging].[DieselRawData] (nolock) [D]
left outer join   [dim].[Company] (nolock) [Co]
   on             [D].[BusinessUnit]      =  [Co].[CompanyName]
left outer join   [dim].[TransactionType] (nolock) [T]
   on             [D].[TransactionType]   =  [T].[TransactionType]
left outer join   [dim].[Location] (nolock) [L]
   on             [D].[Location]          =  [L].[Location]
left outer join   [dim].[Scenario] (nolock) [Sc]
   on             [D].[Scenario]          =  [Sc].[Scenario]
left outer join   [dim].[AssetType] (nolock) [At]
   on             [D].[AssetType]         =  [At].[AssetType]
left outer join   [dim].[AssetFunction] (nolock) [Af]
   on             [D].[AssetFunction]     =  [Af].[AssetFunction]
left outer join   [dim].[UnitOfMeasure] (nolock) [U]
   on             [D].[UnitOfMeasure]     =  [U].[UnitOfMeasure]
left outer join   [dim].[CostCentre] (nolock) [CC]
   on             [D].[CostCentreCode]    =  [CC].[CostCentreCode]
left outer join   [dim].[CostElement] (nolock) [CE]
   on             [D].[CostElementCode]   =  [CE].[CostElementCode]
left outer join   [dim].[CostCentreElement] (nolock) [CCE]
   on             [CC].[CostCentreID]     =  [CCE].[CostCentreID]
  and             [CE].[CostElementID]    =  [CCE].[CostElementID]
