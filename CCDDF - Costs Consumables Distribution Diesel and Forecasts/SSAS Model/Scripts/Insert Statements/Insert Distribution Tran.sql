

INSERT INTO [RDM_Finance].[fact].[DistributionTran]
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
           ,[Amount]
           ,[Quantity]
           ,[MartLoadDate]
           ,[MartUpdateDate]
           ,[LoadDate])
SELECT [Name]                        [Name]
      ,[Document Number]             [DocumentNumber]
      ,[Document Date]               [DocumentDate]
      ,[Posting Date]                [PostingDate]
      ,[Object_number]               [ObjectNumber]
      ,[Controlling Area]            [ControllingArea]
      ,Cu.CurrencyID                 [CurrencyID]
      ,isnull(Co.CompanyID,6)        [CompanyID]
      ,isnull(BU.BusinessUnitID,6)   [BusinessUnitID]
      ,D.DepartmentID                [DepartmentID]
      ,CC.CostCentreID               [CostCentreID]
      ,CE.CostElementID              [CostElementID]
      ,CCE.CC_CE_ID                  [CC_CE_ID]
      ,c.[Amount]                    [Amount]
      ,0                             [Quantity]
      ,c.[MartLoadDate]              [MartLoadDate]
      ,isnull(c.[MartUpdateDate],c.[MartLoadDate])            [MartUpdateDate]
      ,getdate()                     [LoadDate]
from              (select *, 
                  case when len(isnull([Currency_Key],'UNA')) <3 then 'UNA' else isnull([Currency_Key],'UNA') end  CurrencyCode,
                  case when len(isnull(CostCentre,'Unnasigned')) <3 then 'Unnasigned' else isnull(CostCentre,'Unnasigned') end CCC,
                  case when len(isnull(Department,'Unnasigned')) <3 then 'Unnasigned' else isnull(Department,'Unnasigned') end DepartmentName
                  from [RDM_Finance].[fact].[Distribution]) C
left outer join   [RDM_Finance].[dim].[Currency] Cu
   on             C.CurrencyCode = Cu.[CurrencyCode]
left outer join   (select CompanyID, CompanyCode, BusinessUnit from [RDM_Finance].[dim].[Company]) Co
   on             C.[CompanyCode] = Co.CompanyCode
left outer join   (select BusinessUnitID, BusinessUnit from [RDM_Finance].[dim].[BusinessUnit]) BU
   on             Co.BusinessUnit = BU.[BusinessUnit]
left outer join   (select DepartmentID, DepartmentName from [RDM_Finance].[dim].[Department]) D
   on             C.DepartmentName = D.DepartmentName
left outer join   (select CostCentreID, CostCentre from [RDM_Finance].[dim].[CostCentre]) CC
   on             C.CostCentre = CC.CostCentre
left outer join   (select CostElementID, CostElement from [RDM_Finance].[dim].[CostElement]) CE
   on             C.[CostElement] = CE.CostElement
left outer join   (select CostElementID, CostCentreID, CC_CE_ID from [RDM_Finance].[dim].[CostCentreElement]) CCE
   on             CC.CostCentreID = CCE.CostCentreID
  and             CE.CostElementID = CCE.CostElementID

