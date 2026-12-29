

insert into [RDM_Finance].[fact].[ConsumptionTran]
           ([Name]
           ,[DocumentNumber]
           ,[DocumentDate]
           ,[PostingDate]
           ,[PurchasingDocumentNumber]
           ,[ControllingArea]
           ,[CurrencyID]
           ,[UnitOfMeasureID]
           ,[PostedUnitOfMeasureID]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[DepartmentID]
           ,[CostCentreID]
           ,[CostElementID]
           ,[CC_CE_ID]
           ,[ConsumableItemID]
           ,[MaterialNumber]
           ,[Amount]
           ,[Quantity]
           ,[MartLoadDate]
           ,[MartUpdateDate]
           ,[LoadDate])
SELECT [Name]                                       [Name]
      ,[Document Number]                            [DocumentNumber]
      ,[Document Date]                              [DocumentDate]
      ,[Posting Date]                               [PostingDate]
      ,[Purchasing Document Number]                 [PurchasingDocumentNumber]
      ,isnull([Controlling Area],'IM01')            [ControllingArea]
      ,Cu.CurrencyID                                [CurrencyID]
      ,isnull(U.UnitOfMeasureID,2)                  [UnitOfMeasureID]
      ,isnull(UP.UnitOfMeasureID,2)                 [PostedUnitOfMeasureID]
      ,Co.CompanyID                                 [CompanyID]
      ,BU.BusinessUnitID                            [BusinessUnitID]
      ,isnull(D.DepartmentID,17)                    [DepartmentID]
      ,CC.CostCentreID                              [CostCentreID]
      ,CE.CostElementID                             [CostElementID]
      ,CCE.CC_CE_ID                                 [CC_CE_ID]
      ,C.ConsumablesID                              [ConsumableItemID]
      ,c.[Material Number]                           [MaterialNumber]
      ,c.[Amount]                                    [Amount]
      ,c.[Total_Quantity]                            [Quantity]
      ,c.[MartLoadDate]
      ,isnull(c.[MartUpdateDate],c.[MartLoadDate])  [MartUpdateDate]
      ,getdate() [LoadDate]
from              (select *, 
                  case when len(isnull([Currency_Key],'UNA')) <3 then 'UNA' else isnull([Currency_Key],'UNA') end  CurrencyCode,
                  case when len(isnull([CostCentre],'Unnasigned')) <3 then 'Unnasigned' else isnull([CostCentre],'Unnasigned') end CCC,
                  case when len(isnull(Department,'Unnasigned')) <3 then 'Unnasigned' else isnull(Department,'Unnasigned') end DepartmentName
                  from [RDM_Finance].[fact].[Consumption]) C
left outer join   [RDM_Finance].[dim].[Currency] Cu
   on             C.CurrencyCode = Cu.[CurrencyCode]
left outer join   (select UnitOfMeasureCode, UnitOfMeasure, UnitOfMeasureID from [RDM_Finance].[dim].[UnitOfMeasure])  U
   on             C.[Unit_of_Measure] = U.UnitOfMeasureCode
left outer join   (select UnitOfMeasureCode, UnitOfMeasure, UnitOfMeasureID from [RDM_Finance].[dim].[UnitOfMeasure])  UP
   on             C.[Posted_Unit_of_Measure] = UP.UnitOfMeasureCode
left outer join   (select CompanyID, CompanyCode, BusinessUnit from [RDM_Finance].[dim].[Company])  Co
   on             C.[CompanyCode] = Co.CompanyCode
left outer join   (select BusinessUnitID, BusinessUnit from [RDM_Finance].[dim].[BusinessUnit]) BU
   on             Co.BusinessUnit = BU.[BusinessUnit]
left outer join   (select DepartmentID, DepartmentName from [RDM_Finance].[dim].[Department]) D
   on             C.DepartmentName = D.DepartmentName
left outer join   (select CostCentreID, CostCentre from [RDM_Finance].[dim].[CostCentre]) CC
   on             C.[CostCentre] = CC.CostCentre
left outer join   (select CostElementID, CostElement from [RDM_Finance].[dim].[CostElement]) CE
   on             C.[CostElement] = CE.CostElement
left outer join   (select CostElementID, CostCentreID, CC_CE_ID from [RDM_Finance].[dim].[CostCentreElement]) CCE
   on             CC.CostCentreID = CCE.CostCentreID
  and             CE.CostElementID = CCE.CostElementID

--  drop table #CC
--  select distinct CostCentre, [CostCentreName]
--  into #CC
--  from [RDM_Finance].[fact].[Consumption]

--select CC.*
--from #CC CC
--left outer join dim.CostCentre C
--on CC.CostCentre = C.CostCentre
--where C.CostCentre is null

--update [RDM_Finance].[fact].[Consumption]
--set CostCentre = 'UNA', CostCentreName = 'Unnasigned'
--where CostCentre is null

--  drop table #CE
--  select distinct CostElement, [CostElementName]
--  into #CE
--  from [RDM_Finance].[fact].[Consumption]

--  select CE.*
--from #CE CE
--left outer join dim.CostElement C
--on CE.CostElement = C.CostElement
--where C.CostElement is null
--drop table #CCE
--  select distinct CostElement, [CostElementName], CostCentre,[CostCentreName]
--  into #CCE
--  from [RDM_Finance].[fact].[Consumption]

--  insert into dim.CostCentreElement(
--          [CostCentreID]
--          ,[CC_Node]
--          ,[CC_Level1]
--          ,[CC_Level1_Name]
--          ,[CC_Level2]
--          ,[CC_Level2_Name]
--          ,[CC_Level3]
--          ,[CC_Level3_Name]
--          ,[CC_Level4]
--          ,[CC_Level4_Name]
--          ,[CC_Level5]
--          ,[CC_Level5_Name]
--          ,[CC_Level6]
--          ,[CC_Level6_Name]
--          ,[CC_Level7]
--          ,[CC_Level7_Name]
--          ,[CC_Level8]
--          ,[CC_Level8_Name]
--          ,[CC_Level9]
--          ,[CC_Level9_Name]
--          ,[CC_Level10]
--          ,[CC_Level10_Name]
--          ,[CC_Level11]
--          ,[CC_Level11_Name]
--          ,[CostElementID]
--          ,[CE_Node]
--          ,[CE_Level1]
--          ,[CE_Level1_Name]
--          ,[CE_Level2]
--          ,[CE_Level2_Name]
--          ,[CE_Level3]
--          ,[CE_Level3_Name]
--          ,[CE_Level4]
--          ,[CE_Level4_Name]
--          ,[CE_Level5]
--          ,[CE_Level5_Name]
--          ,[CE_Level6]
--          ,[CE_Level6_Name]
--          ,[CE_Level7]
--          ,[CE_Level7_Name]
--          ,[CE_Level8]
--          ,[CE_Level8_Name]
--          ,[CE_Level9]
--          ,[CE_Level9_Name]
--          ,[CE_Level10]
--          ,[CE_Level10_Name]
--          ,[CE_Level11]
--          ,[CE_Level11_Name])
--select  C.[CostCentreID]
--          ,C.[CC_Node]
--          ,C.[CC_Level1]
--          ,C.[CC_Level1_Name]
--          ,C.[CC_Level2]
--          ,C.[CC_Level2_Name]
--          ,C.[CC_Level3]
--          ,C.[CC_Level3_Name]
--          ,C.[CC_Level4]
--          ,C.[CC_Level4_Name]
--          ,C.[CC_Level5]
--          ,C.[CC_Level5_Name]
--          ,C.[CC_Level6]
--          ,C.[CC_Level6_Name]
--          ,C.[CC_Level7]
--          ,C.[CC_Level7_Name]
--          ,C.[CC_Level8]
--          ,C.[CC_Level8_Name]
--          ,C.[CC_Level9]
--          ,C.[CC_Level9_Name]
--          ,C.[CC_Level10]
--          ,C.[CC_Level10_Name]
--          ,C.[CC_Level11]
--          ,C.[CC_Level11_Name]
--          ,E.[CostElementID]
--          ,E.[CE_Node]
--          ,E.[CE_Level1]
--          ,E.[CE_Level1_Name]
--          ,E.[CE_Level2]
--          ,E.[CE_Level2_Name]
--          ,E.[CE_Level3]
--          ,E.[CE_Level3_Name]
--          ,E.[CE_Level4]
--          ,E.[CE_Level4_Name]
--          ,E.[CE_Level5]
--          ,E.[CE_Level5_Name]
--          ,E.[CE_Level6]
--          ,E.[CE_Level6_Name]
--          ,E.[CE_Level7]
--          ,E.[CE_Level7_Name]
--          ,E.[CE_Level8]
--          ,E.[CE_Level8_Name]
--          ,E.[CE_Level9]
--          ,E.[CE_Level9_Name]
--          ,E.[CE_Level10]
--          ,E.[CE_Level10_Name]
--          ,E.[CE_Level11]
--          ,E.[CE_Level11_Name]
--  from #CCE CCE
--left outer join dim.CostCentre C
--on CCE.CostCentre = C.CostCentre
--left outer join dim.CostElement E
--on CCE.CostElement = E.CostElement
--and cce.CostCentre = C.CostCentre
--  left outer join dim.CostCentreElement CCCE
--  on C.CostCentreID = CCCE.CostCentreID
--  and E.CostElementID = CCCE.CostElementID
--where CCCe.CostCentreID is null

--select CostCentreID, CostElementID, count(*)
--from dim.CostCentreElement
--group by CostCentreID, CostElementID
--order by count(*) desc