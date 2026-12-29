set ansi_nulls on 
go

set quoted_identifier on
go

--drop view [fact].[uvw_Consumables_Data]
create view [fact].[uvw_Consumables_Data]
--with schemabinding
as

   select             CT.[Name]
                     ,CT.[DocumentNumber]
                     ,CT.[CurrencyID]
                     ,Cu.CurrencyCode
                     ,CT.[UnitOfMeasureID]
                     ,U.UnitOfMeasure
                     ,CT.[PostedUnitOfMeasureID]
                     ,PU.UnitOfMeasure PostedUnitOfMeasure
                     ,CT.[ControllingArea]
                     ,CT.[CompanyID]
                     ,Co.Company
                     ,CT.[BusinessUnitID]
                     ,Bu.BusinessUnit
                     ,CT.[DepartmentID]
                     ,D.DepartmentName [Department]
                     ,CT.[CostCentreID]
                     ,CC.CostCentre
                     ,CC.CostCentreName
                     ,CC.[CC_Level1]
                     ,CC.[CC_Level1_Name]
                     ,CC.[CC_Level2]
                     ,CC.[CC_Level2_Name]
                     ,CC.[CC_Level3]
                     ,CC.[CC_Level3_Name]
                     ,CC.[CC_Level4]
                     ,CC.[CC_Level4_Name]
                     ,CC.[CC_Level5]
                     ,CC.[CC_Level5_Name]
                     ,CC.[CC_Level6]
                     ,CC.[CC_Level6_Name]
                     ,CC.[CC_Level7]
                     ,CC.[CC_Level7_Name]
                     ,CC.[CC_Level8]
                     ,CC.[CC_Level8_Name]
                     ,CC.[CC_Level9]
                     ,CC.[CC_Level9_Name]
                     ,CC.[CC_Level10]
                     ,CC.[CC_Level10_Name]
                     ,CC.[CC_Level11]
                     ,CC.[CC_Level11_Name]
                     ,CT.[CostElementID]
                     ,CE.CostElement
                     ,CE.CostElementName
                     ,CE.[CE_Level1]
                     ,CE.[CE_Level1_Name]
                     ,CE.[CE_Level2]
                     ,CE.[CE_Level2_Name]
                     ,CE.[CE_Level3]
                     ,CE.[CE_Level3_Name]
                     ,CE.[CE_Level4]
                     ,CE.[CE_Level4_Name]
                     ,CE.[CE_Level5]
                     ,CE.[CE_Level5_Name]
                     ,CE.[CE_Level6]
                     ,CE.[CE_Level6_Name]
                     ,CE.[CE_Level7]
                     ,CE.[CE_Level7_Name]
                     ,CE.[CE_Level8]
                     ,CE.[CE_Level8_Name]
                     ,CE.[CE_Level9]
                     ,CE.[CE_Level9_Name]
                     ,CE.[CE_Level10]
                     ,CE.[CE_Level10_Name]
                     ,CE.[CE_Level11]
                     ,CE.[CE_Level11_Name]
                     ,CT.[CC_CE_ID]
                     ,CT.[ScenarioID]
                     ,Sc.Scenario
                     ,CT.[ConsumableItemID]
                     ,CI.ConsumableName [Consumable]
                     ,CT.[MaterialNumber]
                     ,CT.[PurchasingDocumentNumber]
                     ,CT.[Year]
                     ,CT.[Month]
                     ,CT.[DocumentDate]
                     ,CT.[PostingDate]
                     ,CT.[Amount]
                     ,CT.[TotalQuantity]
                     ,CT.[MartLoadDate]
                     ,CT.[MartUpdateDate]
                     ,CT.[LoadDate] 
   from              [fact].[ConsumablesTran] (nolock) CT
   left outer join   [dim].[Currency] (nolock) Cu
      on             CT.[CurrencyID]      =     Cu.[CurrencyID]
   left outer join   [dim].[UnitOfMeasure] (nolock) U
      on             CT.UnitOfMeasureID   =     U.UnitOfMeasureID
   left outer join   [dim].[UnitOfMeasure] (nolock) PU
      on             CT.[PostedUnitOfMeasureID] = PU.UnitOfMeasureID
   left outer join   [dim].[Company] (nolock) Co
     on              CT.CompanyID = Co.CompanyID
   left outer join   [dim].[BusinessUnit] (nolock) Bu
      on             CT.BusinessUnitID    =  Bu.BusinessUnitID
   left outer join   [dim].[Department] (nolock) D
      on             CT.DepartmentID      =  D.DepartmentID
   left outer join   [dim].[CostCentre] (nolock) CC
      on             CT.CostCentreID      =  CC.CostCentreID
   left outer join   [dim].CostElement (nolock) CE
      on             CT.CostElementID     =  CE.CostElementID
   left outer join   [dim].[CostCentreElement] (nolock) CCE
      on             CT.CC_CE_ID          =  CCE.CC_CE_ID
   left outer join   [dim].[Scenario] (nolock) Sc
      on             CT.ScenarioID        =  Sc.ScenarioID
   left outer join   [dim].[ConsumableItem] (nolock) CI
      on             CT.ConsumableItemID = CI.ConsumableItemID

go