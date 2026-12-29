USE [RDM_Finance]
GO
update dim.productkpi set product = null, description = null where productID = 18
INSERT INTO [fact].[QualitiesTranDOM]
           ([TranDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[MarketID]
           ,[ProductID]
           ,[QualitiesID]
           ,[CustomerID]
           ,[Amount]
           ,[Quantity]
           ,[SourceLoadDateTime]
           ,[LoadDate])
SELECT [Date]
      ,Bu.BusinessUnitID C
      ,Bu.BusinessUnitID
      ,M.MarketID
      ,isnull(P.ProductID,18)
      ,Q.[QualitiesID]
      ,isnull(Cu.CustomerID,11)
      ,[Value]
      ,0
      ,LoadDateTime
      ,getdate()

  FROM [RDM_Finance].[staging].[domestic_qualities] d
  left outer join dim.DimensionMap DM
  on D.Bu = DM.BusinessUnitText
  left outer join dim.BusinessUnit BU
  on DM.GlobalText = bu.BusinessUnitName
  left outer join dim.market m
  on d.Market = M.MarketName
  left outer join dim.ProductKPI P
  on d.Product = P.ProductDisplay
  left outer join dim.Qualities Q
  on D.Quality = Q.QualityDisplay
  left outer join dim.Customer Cu
  on D.CustomerName = Cu.CustomerName
  where [date] <= '2026-07-31'
  --6857
  --1226
  --5631
  --6857
select count(*) from [fact].[QualitiesTranDOM]